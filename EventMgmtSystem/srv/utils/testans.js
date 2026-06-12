const { notify } = require('./ans');

notify(
    'Aishwarya',
    'SAP CAP Event'
)
.then(() => {
    console.log('SUCCESS');
})
.catch((err) => {
    console.error('ERROR');
    console.error(err);
});