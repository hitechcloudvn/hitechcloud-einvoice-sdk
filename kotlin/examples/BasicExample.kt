// Example: credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-einvoice-kotlin:0.2.0.
package vn.hitechcloud.kotlin.einvoice.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.einvoice.ApiException
import vn.hitechcloud.kotlin.einvoice.Einvoice

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Einvoice()
        try {
            val result = client.account.ping()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
