Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440163;
	b=b4fPgl2ox8iNmaaNd02tepyDKj7HW6+IM+gv6wHl0h/OHKxPJ5uh3MxJLpyqSq70DDrW
	 ZE1rk2uMgziwH+sXgsnHgcdNRKKE8Vh/frSZ5kmDuIoHY92rI1pVY34uKSPv4BtZi8sbO
	 llVg2nXM71QjnSAFc1Ficrsk5fGttAJKNE4SMsMHbPsdet6yf1jeOnEq11hXpwOuVvLFZ
	 /QWRRIXZG/1LTBXMWX9q1T4VXWZz58GkhkzBF/oBlry5Cmyq/Tet0QQsyQG4rwrqyTOS+
	 k3itN8NAX2bBlt3/+vYXibPdrf98phwXds5IfJUnedeQXgB8doRt9dvDyZQfOPcbbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=jOQlDB+obh2uDd/dZNWjEkv52g8DUiJu6bQhpvr1JKo=;
	b=FUI6x6nwEy5DEKJ74cGOhdFZdPXtYQDs2DWUTVx/EnkxEzJB0EUaXFKb66HljGnzvG7r
	 hMhYxp2Csc8mUp5J5+2uwTIl8f655DV8owzQ8KqY+3jgGsCmlekluL7+lOaRXsFK4TmsY
	 5Sv41YMF4RxE7rcjUk4rxN6oUcsNvNj9UEcPZn7KREuskj+pSnqoJ8SMu9oq026u/CPMy
	 51HVdrOCRoWRXHwtUNXuCHZsgvdlyIJZuHX17NEWmIrLpNM0kGhYdZSlS/wtuavKyufN8
	 GwsE27aK3EEEToNW4AsEL9l7XDOx3Tcwacko4qw2+APiFxO0v8OowLQEDJ1O/QUDw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaTjjQYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7802606A327;
	Wed, 16 Dec 2026 16:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaTjjQYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F1A1F00936;
	Wed, 16 Dec 2026 16:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440162;
	bh=jOQlDB+obh2uDd/dZNWjEkv52g8DUiJu6bQhpvr1JKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VaTjjQYDaaX3YB6x0bCUFG3yVcGdNT+jLNWZUOJaSG6CaZK37wKbk7JZhxeiiA8GA
	 Q2hH2ViZ8jKSQvzAWnzn1vQnN8eoOv16bboPDsYqUIq4zUBsI3yAYHmCrCq2+NoUTQ
	 Vsu1Cx1cLdpx79voABxgqAHLuYTIjmlcAvCM+FL0y2EJW/x1l0z8/hwmYGsEtfyvps
	 aGCvd1T9gPoip/0k21pAa6ReSS0FrYjLf4zNT0kS2ZnFRudnAbO3xSP7K7j+jfGRQW
	 /CRWqqhfnY8aW6fYQOCrL5R7q4qGkxwm2PRJd+ueW1bjHlahGrkJdWp08oInHIy977
	 9LWr2bQKbnDQQ==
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
Subject: [PATCH v2 04/19] USB: serial: Register USB drivers with their owning module
Date: Wed, 16 Dec 2026 18:55:24 +0200
Message-ID: <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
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
 drivers/usb/serial/usb-serial.c | 6 ++++--
 include/linux/usb/serial.h      | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f08ba..8d5c98f37b70 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -1512,6 +1512,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
  * __usb_serial_register_drivers - register drivers for a usb-serial module
  * @serial_drivers: NULL-terminated array of pointers to drivers to be registered
  * @owner: owning module
+ * @mod_name: name of the module containing the serial drivers
  * @name: name of the usb_driver for this set of @serial_drivers
  * @id_table: list of all devices this @serial_drivers set binds to
  *
@@ -1519,7 +1520,8 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
  * creates a struct usb_driver with the name @name and id_table of @id_table.
  */
 int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers[],
-				  struct module *owner, const char *name,
+				  struct module *owner, const char *mod_name,
+				  const char *name,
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
index 5866f19d3c7b..85003b847794 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -321,9 +321,11 @@ struct usb_serial_driver {
 	container_of(d, struct usb_serial_driver, driver)
 
 #define usb_serial_register_drivers(serial_drivers, name, id_table) \
-	__usb_serial_register_drivers(serial_drivers, THIS_MODULE, name, id_table)
+	__usb_serial_register_drivers(serial_drivers, THIS_MODULE, \
+				      KBUILD_MODNAME, name, id_table)
 int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers[],
-				  struct module *owner, const char *name,
+				  struct module *owner, const char *mod_name,
+				  const char *name,
 				  const struct usb_device_id *id_table);
 void usb_serial_deregister_drivers(struct usb_serial_driver *const serial_drivers[]);
 void usb_serial_port_softint(struct usb_serial_port *port);

-- 
2.56.1

