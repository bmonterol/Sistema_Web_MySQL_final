const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();

app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'tu_contraseña_mysql',       //  !!!!!!!  Cambiar a tu contraseña de MySQL  !!!!!!
    database: 'sistema_web'
});


//////////////////////////////////////////////

// Servicio 1: obtener datos de un cliente
app.get('/work-order-system/customer', (req, res) => {
    const idCustomer = req.query['id-customer'];

    if (!idCustomer) {
        return res.status(400).json({
            status: 'error',
            code: 400,
            message: 'Recurso no encontrado',
            data: { observation: 'El id-customer es requerido' }
        });
    }

    const queryCliente = `
        SELECT c.ID_CLIENTE, c.NOMBRES, c.APELLIDO_PATERNO, c.APELLIDO_MATERNO,
               d.TIPO, d.CALLE, co.NOMBRE as COMUNA
        FROM CLIENTE c
        JOIN DIRECCION d ON c.ID_CLIENTE = d.ID_CLIENTE
        JOIN COMUNA co ON d.ID_COMUNA = co.ID_COMUNA
        WHERE c.ID_CLIENTE = ?
    `;

    db.query(queryCliente, [idCustomer], (err, clienteRows) => {
        if (err) {
            return res.status(500).json({
                status: 'error',
                code: 500,
                message: 'Error en el servidor',
                data: { observation: err.message }
            });
        }

        if (clienteRows.length === 0) {
            return res.status(404).json({
                status: 'error',
                code: 404,
                message: 'Recurso no encontrado',
                data: { observation: 'El cliente no existe' }
            });
        }

        const cliente = clienteRows[0];

        const installationAddress = clienteRows.find(r => r.TIPO === 'instalacion');
        const billingAddress = clienteRows.find(r => r.TIPO === 'facturacion');

        const queryServicios = `
            SELECT s.ID_SERVICIO, s.DESCRIPCION
            FROM SERVICIO s
            JOIN OFERTA_SERVICIO os ON s.ID_SERVICIO = os.ID_SERVICIO
            JOIN OFERTA o ON os.ID_OFERTA = o.ID_OFERTA
            JOIN CLIENTE_OFERTA co ON o.ID_OFERTA = co.ID_OFERTA
            WHERE co.ID_CLIENTE = ?
        `;

        db.query(queryServicios, [idCustomer], (err, servicioRows) => {
            if (err) {
                return res.status(500).json({
                    status: 'error',
                    code: 500,
                    message: 'Error en el servidor',
                    data: { observation: err.message }
                });
            }

            const queryEquipos = `
                SELECT e.ID_EQUIPO, e.DESCRIPCION
                FROM EQUIPO e
                JOIN OFERTA_EQUIPO oe ON e.ID_EQUIPO = oe.ID_EQUIPO
                JOIN OFERTA o ON oe.ID_OFERTA = o.ID_OFERTA
                JOIN CLIENTE_OFERTA co ON o.ID_OFERTA = co.ID_OFERTA
                WHERE co.ID_CLIENTE = ?
            `;

            db.query(queryEquipos, [idCustomer], (err, equipoRows) => {
                if (err) {
                    return res.status(500).json({
                        status: 'error',
                        code: 500,
                        message: 'Error en el servidor',
                        data: { observation: err.message }
                    });
                }

                res.json({
                    status: 'success',
                    code: 200,
                    message: 'Solicitud procesada correctamente',
                    data: {
                        customer: {
                            idCustomer: cliente.ID_CLIENTE,
                            name: cliente.NOMBRES,
                            lastName: cliente.APELLIDO_PATERNO,
                            motherMaidenName: cliente.APELLIDO_MATERNO,
                            address: {
                                installationAddress: {
                                    street: installationAddress ? `${installationAddress.CALLE}, ${installationAddress.COMUNA}` : null
                                },
                                billingAddress: {
                                    street: billingAddress ? `${billingAddress.CALLE}, ${billingAddress.COMUNA}` : null
                                }
                            },
                            serviceList: servicioRows.map(s => ({
                                idService: s.ID_SERVICIO,
                                serviceName: s.DESCRIPCION
                            })),
                            equipmentList: equipoRows.map(e => ({
                                idEquipment: e.ID_EQUIPO,
                                equipmentName: e.DESCRIPCION
                            }))
                        }
                    }
                });
            });
        });
    });
});


//////////////////////////////////////////////////////

// Servicio 2: obtener lista de servicios
app.get('/work-order-system/get-services', (req, res) => {
    const idService = req.query['id-service'];

    let query = 'SELECT * FROM SERVICIO';
    let params = [];

    if (idService) {
        query = 'SELECT * FROM SERVICIO WHERE ID_SERVICIO = ?';
        params = [idService];
    }

    db.query(query, params, (err, results) => {
        if (err) {
            return res.status(500).json({
                status: 'error',
                code: 500,
                message: 'Error en el servidor',
                data: { observation: err.message }
            });
        }

        if (results.length === 0) {
            return res.status(404).json({
                status: 'error',
                code: 404,
                message: 'Recurso no encontrado',
                data: { observation: 'No hay servicios vigentes en el sistema' }
            });
        }

        res.json({
            status: 'success',
            code: 200,
            message: 'Solicitud procesada correctamente',
            data: {
                serviceList: results.map(s => ({
                    idService: s.ID_SERVICIO,
                    serviceName: s.DESCRIPCION
                }))
            }
        });
    });
});

//////////////////////////////////////////////////////////////

// Servicio 3: obtener lista de equipos
app.get('/work-order-system/get-equipment', (req, res) => {
    const idEquipment = req.query['id-equipment'];

    let query = 'SELECT * FROM EQUIPO';
    let params = [];

    if (idEquipment) {
        query = 'SELECT * FROM EQUIPO WHERE ID_EQUIPO = ?';
        params = [idEquipment];
    }

    db.query(query, params, (err, results) => {
        if (err) {
            return res.status(500).json({
                status: 'error',
                code: 500,
                message: 'Error en el servidor',
                data: { observation: err.message }
            });
        }

        if (results.length === 0) {
            return res.status(404).json({
                status: 'error',
                code: 404,
                message: 'Recurso no encontrado',
                data: { observation: 'No hay equipos vigentes en el sistema' }
            });
        }

        res.json({
            status: 'success',
            code: 200,
            message: 'Solicitud procesada correctamente',
            data: {
                equipmentList: results.map(e => ({
                    idEquipment: e.ID_EQUIPO,
                    equipmentName: e.DESCRIPCION
                }))
            }
        });
    });
});

/////////////////////////////////////////////////////////////////

// Servicio 4: registrar una oferta
app.post('/work-order-system/create-offer', (req, res) => {
    const { offerName, serviceList, equipmentList } = req.body;

    if (!offerName || !serviceList || !equipmentList) {
        return res.status(400).json({
            status: 'error',
            code: 400,
            message: 'Recurso no encontrado',
            data: { observation: 'offerName, serviceList y equipmentList son requeridos' }
        });
    }

    const queryValidarServicios = `SELECT ID_SERVICIO FROM SERVICIO WHERE ID_SERVICIO IN (?)`;

    db.query(queryValidarServicios, [serviceList], (err, serviciosEncontrados) => {
        if (err) {
            return res.status(500).json({
                status: 'error',
                code: 500,
                message: 'Error en el servidor',
                data: { observation: err.message }
            });
        }

        if (serviciosEncontrados.length !== serviceList.length) {
            return res.status(404).json({
                status: 'error',
                code: 404,
                message: 'Recurso no encontrado',
                data: { observation: 'Uno o más servicios no existen en el sistema' }
            });
        }

        const queryValidarEquipos = `SELECT ID_EQUIPO FROM EQUIPO WHERE ID_EQUIPO IN (?)`;

        db.query(queryValidarEquipos, [equipmentList], (err, equiposEncontrados) => {
            if (err) {
                return res.status(500).json({
                    status: 'error',
                    code: 500,
                    message: 'Error en el servidor',
                    data: { observation: err.message }
                });
            }

            if (equiposEncontrados.length !== equipmentList.length) {
                return res.status(404).json({
                    status: 'error',
                    code: 404,
                    message: 'Recurso no encontrado',
                    data: { observation: 'Uno o más equipos no existen en el sistema' }
                });
            }

            const queryInsertOferta = `INSERT INTO OFERTA (CODIGO_OFERTA, DESCRIPCION) VALUES (?, ?)`;
            const codigoOferta = 'OF' + Date.now();

            db.query(queryInsertOferta, [codigoOferta, offerName], (err, resultOferta) => {
                if (err) {
                    return res.status(500).json({
                        status: 'error',
                        code: 500,
                        message: 'Error en el servidor',
                        data: { observation: err.message }
                    });
                }

                const idOferta = resultOferta.insertId;

                const serviciosValues = serviceList.map(idServicio => [idOferta, idServicio]);
                db.query(`INSERT INTO OFERTA_SERVICIO (ID_OFERTA, ID_SERVICIO) VALUES ?`, [serviciosValues], (err) => {
                    if (err) {
                        return res.status(500).json({
                            status: 'error',
                            code: 500,
                            message: 'Error en el servidor',
                            data: { observation: err.message }
                        });
                    }

                    const equiposValues = equipmentList.map(idEquipo => [idOferta, idEquipo]);
                    db.query(`INSERT INTO OFERTA_EQUIPO (ID_OFERTA, ID_EQUIPO) VALUES ?`, [equiposValues], (err) => {
                        if (err) {
                            return res.status(500).json({
                                status: 'error',
                                code: 500,
                                message: 'Error en el servidor',
                                data: { observation: err.message }
                            });
                        }

                        res.json({
                            status: 'success',
                            code: 200,
                            message: 'Solicitud procesada correctamente',
                            data: {
                                idOffer: idOferta,
                                offerName: offerName
                            }
                        });
                    });
                });
            });
        });
    });
});

///////////////////////////////////////////////////////////////

db.connect((err) => {
    if (err) {
        console.error('Error conectando a MySQL:', err);
        return;
    }
    console.log('Conectado a MySQL');
});

app.listen(3000, () => {
    console.log('Servidor corriendo en puerto 3000');
});