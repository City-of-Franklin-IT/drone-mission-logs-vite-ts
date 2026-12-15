import logo from '@/assets/icons/cof/cof-it-horizontal-white.png'

// Components
import * as Components from './components'

function Footer() {

  return (
    <footer className="relative flex flex-col bg-neutral/40 mt-auto px-4 py-6 pb-12 lg:px-0 lg:pb-6 lg:min-h-[16vh]">
      <div className="flex items-center justify-center m-auto">
        <img src={logo} alt="City of Franklin Information Technology" className="w-48 lg:w-72 opacity-80" />
        <p className="text-neutral-content font-myriad mt-auto lg:text-xl">© {new Date().getFullYear()}</p>
      </div>
      <Components.DocsBtn />
    </footer>
  )
}
export default Footer