const path = require('path')

/**
 * 让 scss 能解析 node_modules 下的包（如 uview-ui/theme.scss），解决 dart-sass 报错：
 * SassError: Can't find stylesheet to import.
 */
module.exports = {
	transpileDependencies: ['uview-ui'],
	css: {
		loaderOptions: {
			scss: {
				sassOptions: {
					includePaths: [path.resolve(__dirname, 'node_modules')]
				}
			}
		}
	}
}