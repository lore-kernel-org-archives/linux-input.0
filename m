Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440217;
	b=q5eEq1JSoaGHPB5JqY74ljqboHD8H4PTU/gPVfIRwryzaBWI8YEfhSuxVdpgcxshUH2O
	 J49RkSdlCRWTfQEb61l2tGKyyNhIE5oKBup9MtMPBUXwDDVxRUcHszJ2uDPPy3FqJHTxb
	 BI3qZDCU9RaQrr4tP9Ig/ncPZoJy7BonfmOHvKzOcOkAvfM8H6IyFHd1zysrTbzQ3QWJv
	 wMCf7ObZlNhb52aPO/9GSnC6cBbS6v27xEXVWRz3YZilA6aSKWOE0n6DXzmuznvZ9uhgR
	 3br/LYzDIctPT+qgRDhjUsq6/GTk5ijPX/CCr9UIbo7Xt2HHyH0nJxqD+7UW9a+2tog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=nC+ulJqMvilFgNHO2tTVhKAB5qSzbF3Geobxjj15X10=;
	b=LkKaK9JS2cwCdBQ5sUXFa698TtUOEnAiH7OSPCJPoCB36DVTKgPSe+tdc+PnW9QYZXOv
	 53bW6Fy0pe+zdG8/xO4kL3B1Cs83vN72A004ba9EOg5SoWbMLCTGrTsY3kx2JD1ST4tXx
	 +EB1cxuEq+dpZm5wPiWwtdMWfPcjyM7QMFCYNq81bkF+wnNtl9xjJHkBg9XyJKLeU4ZI9
	 RLsfm0fgtCvoouNQIPKVBDKpWVNaDV4Lj0YOYIlOJw+nSJh843KqQAbSdJCU9N6WiWEmV
	 Mj4WvH/fQnSxfiRZNiNDd5X66M2pjA3+5QGa3aVRCJgj0RlyJzXFhgGz4C5/FKDGDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaUtXMO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECDF606A321;
	Wed, 16 Dec 2026 16:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaUtXMO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BCC1F01567;
	Wed, 16 Dec 2026 16:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440216;
	bh=nC+ulJqMvilFgNHO2tTVhKAB5qSzbF3Geobxjj15X10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eaUtXMO3ElqrSlwA+JHgCw9jI6/oUmME+Oh2MHnkEaqdBkVuDm89PT2LcF9RVnlR5
	 59LUIC8V8Y0hWsv24lGcS3b1xw6u3P1x3mp32ReBTP0Y+j/biVNCX+jQ5q3F6/t2lO
	 tegfsWecn34ef86dgdF+MMos7LYwzd/vZeCYUcPKgtOdZHTpBPWgANP5bshFRskqxM
	 IPLn9/wvZQEUs2ONumGiUkybVFUF3pEAL8nZ3lrxvu43fN2drJz+7QQQ2ni8jHekoY
	 nGWjmBtJYxkxLRItMcthiquyJ5RJ8ltBCYsSDuWLfWWWAPWkC6//k84gb6HkfhGg1e
	 GGdLh6S8kwENg==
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
Subject: [PATCH v2 18/19] Input: serio - use the compatibility driver attachment API
Date: Wed, 16 Dec 2026 18:55:38 +0200
Message-ID: <20261216-usb-fixes-v2-18-a9e33604eecc@nvidia.com>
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

Manual serio binding holds serio_mutex, but generic sysfs probing does
not take that mutex. The two paths can race while updating driver state
or cleaning up a failed probe.

Use device_driver_attach_unrestricted() after the port ID check to
centralize binding and cleanup. Acquire the device lock with
device_trylock() to exclude generic probing, returning -EBUSY instead of
waiting while holding serio_mutex. Map legacy -1 connect failures to
-ENODEV in the probe callback so they are not reported as -EPERM, while
preserving errors returned by the attachment helper.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/input/serio/serio.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/input/serio/serio.c b/drivers/input/serio/serio.c
index 54dd26249b02..f239217d7de4 100644
--- a/drivers/input/serio/serio.c
+++ b/drivers/input/serio/serio.c
@@ -83,26 +83,15 @@ static int serio_bind_driver(struct serio *serio, struct serio_driver *drv)
 {
 	int error;
 
-	if (serio_match_port(drv->id_table, serio)) {
+	if (!serio_match_port(drv->id_table, serio))
+		return 0;
 
-		serio->dev.driver = &drv->driver;
-		if (serio_connect_driver(serio, drv)) {
-			serio->dev.driver = NULL;
-			return -ENODEV;
-		}
+	if (!device_trylock(&serio->dev))
+		return -EBUSY;
 
-		error = device_bind_driver(&serio->dev);
-		if (error) {
-			dev_warn(&serio->dev,
-				 "device_bind_driver() failed for %s (%s) and %s, error: %d\n",
-				 serio->phys, serio->name,
-				 drv->description, error);
-			serio_disconnect_driver(serio);
-			serio->dev.driver = NULL;
-			return error;
-		}
-	}
-	return 0;
+	error = device_driver_attach_unrestricted(&drv->driver, &serio->dev);
+	device_unlock(&serio->dev);
+	return error;
 }
 
 static void serio_find_driver(struct serio *serio)
@@ -744,8 +733,10 @@ static int serio_driver_probe(struct device *dev)
 {
 	struct serio *serio = to_serio_port(dev);
 	struct serio_driver *drv = to_serio_driver(dev->driver);
+	int error;
 
-	return serio_connect_driver(serio, drv);
+	error = serio_connect_driver(serio, drv);
+	return error == -1 ? -ENODEV : error;
 }
 
 static void serio_driver_remove(struct device *dev)

-- 
2.56.1

