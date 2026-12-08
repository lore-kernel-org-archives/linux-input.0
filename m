Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745707;
	b=UzD3Jc2hE/3FYhfbZbw4X2luB1wMoBE1v6FB11OoCtv56F9WgiZXQN3FA7ji2yTfwqRT
	 MaUaIvOWYlO0FQuV+T8LG9+rNUmU9u9/g0vznmEm6sl6vfl6LEsAbc/LBFJYkOfkpoLko
	 sM/2zHAdvW+wu8Cq4DErgUXdJ6lxRusSMKmIFUVZQkwjKOU30hlS9bDSmCOHoqvoAUQh2
	 5yZUiqRWUYuxhMFsFccptc/t/cLzb6uJlkrIuNQui1qywxgUbdOIPZ1AmKVBk10wEtDcI
	 KhlyQKvia6J6TIbffTNImFLkwjmIql6VclmHka6chnvTgrWQU+Mk0FDY2S7sxk/H9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=v600VY2aNTqtS+aOBRMYSk5cMkTX81jpmowUcV1SjX8=;
	b=Lu1IKcKSpkLnaXyguHHTGddZjJb5E+6cULLyCMLpIKH0z2JiF3urGrONFuW8hRQ6cjLg
	 PmS9/dz8/KqPnMSjgIxHHq6AJKcVMwS2YpYUsvzKiq0D7uaSPF17bp/NhpwK7jxPkP3hn
	 GUlqcEAE2LzXYUAwCBw732GMrkP+IhEt/Uee1gi5VfBITcY7e4aEVnavfufx0HRUbY5GD
	 JaWVsHVPEFkDZNDFr7eyFVtdFUbUkfJMWpaBTJSh278c3HOX+WCAD8K+Pi9jK8UDml8Ym
	 o39xQAxqACgpuOTvu+AHIL0OqT2/QyjenkpFl0xznWr2uRruEsWg2uYbdLaL3U31JwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFSbIsXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2745D606A687;
	Tue,  8 Dec 2026 16:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFSbIsXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1571F00A06;
	Tue,  8 Dec 2026 16:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745707;
	bh=v600VY2aNTqtS+aOBRMYSk5cMkTX81jpmowUcV1SjX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RFSbIsXVSctIDlsiR22qqMJIFKwad7GBmnpE8IFd6m4Gn7Iby4Vpu5UCz2KW9xoyD
	 asJm414Da9FK3V+Cb6nbJzGt1vPRPnXsTdZErYtrIbI1ZFXgp5M7zBn1Yl1LPzksne
	 3z6xzxYt4M5II5bIcCauLMqu19nMfL0zBT5itybgLCcW4q92lcQQKTcL1QPUyW8c88
	 yX1gNkpVqFVeYszDVrrQwIINqXDmF9mPPzZxD5diPsCKb882Wl2IJYW/BqZE3oHv+W
	 GOQsHFKRJUkB326wpoif+pHHR+I7Ibcdt1mFGMFsOSJRerHDnylgONodVDmfBnCgBr
	 YKBjunTX68kwA==
From: Leon Romanovsky <leon@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	Mans Rullgard <mans@mansr.com>,
	Dan Williams <djbw@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Lukas Wunner <lukas@wunner.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@osdl.org>,
	Jeff Garzik <jeff@garzik.org>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-input@vger.kernel.org
Subject: [PATCH 04/19] USB: serial: Register USB drivers with their owning module
Date: Tue,  8 Dec 2026 18:01:14 +0200
Message-ID: <20261208-usb-fixes-v1-4-61674379a6f3@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

The USB-serial core allocates each USB driver on behalf of its serial
module, which deregisters and frees it during module exit. Registering
through usb_register() instead identifies the USB-serial core as its
owner, so a module reference does not retain the driver's allocation.

Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
Keep the module name separate from the USB driver name so built-in drivers
also link to the correct module.

Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/serial/usb-serial.c | 4 +++-
 include/linux/usb/serial.h      | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f08ba..ccbd0875339a 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -1513,6 +1513,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
  * @serial_drivers: NULL-terminated array of pointers to drivers to be registered
  * @owner: owning module
  * @name: name of the usb_driver for this set of @serial_drivers
+ * @mod_name: name of the module containing the serial drivers
  * @id_table: list of all devices this @serial_drivers set binds to
  *
  * Registers all the drivers in the @serial_drivers array, and dynamically
@@ -1520,6 +1521,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
  */
 int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers[],
 				  struct module *owner, const char *name,
+				  const char *mod_name,
 				  const struct usb_device_id *id_table)
 {
 	int rc;
@@ -1559,7 +1561,7 @@ int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers
 		}
 	}
 
-	rc = usb_register(udriver);
+	rc = usb_register_driver(udriver, owner, mod_name);
 	if (rc)
 		goto err_free_driver;
 
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 5866f19d3c7b..fcfd0e26e0ff 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -321,9 +321,11 @@ struct usb_serial_driver {
 	container_of(d, struct usb_serial_driver, driver)
 
 #define usb_serial_register_drivers(serial_drivers, name, id_table) \
-	__usb_serial_register_drivers(serial_drivers, THIS_MODULE, name, id_table)
+	__usb_serial_register_drivers(serial_drivers, THIS_MODULE, name, \
+				      KBUILD_MODNAME, id_table)
 int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers[],
 				  struct module *owner, const char *name,
+				  const char *mod_name,
 				  const struct usb_device_id *id_table);
 void usb_serial_deregister_drivers(struct usb_serial_driver *const serial_drivers[]);
 void usb_serial_port_softint(struct usb_serial_port *port);

-- 
2.56.1

