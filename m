Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745700;
	b=41pRXy30YXXfphZ9VGHwvgPT5tYyWPnzl4DqvP6QcMRJDNGvMczHXpOdLy27cTYqXd/F
	 MTaIg8manJ1gt2yn5U/7rNiiSlSSoiuypKH6ndLmdTSmZH283OV/nZfQ23ccHg4M0zq2W
	 RaeBz1JAt2eqQNgsqv/Wpx5puarQlJ+k5umj8bNCNhAUDpH1wRLUiroNlFS+mcVogA/Z8
	 2EZiArN9l9DLMQQD+Uy0ICfBPLe0kK8lVtLkR9yOSbTtaKpOS3J0bMcP0yHQHBGMqAw5E
	 3KlEcZxIjxi+kywcfDjk2/QMFqULu5AppyYGm56WA4T5TIhHtCNbWbLuAH1G4SCje3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=nB5li0bL+EJpaY45hJlCLVnL0iVGwmPT96n3vb0fRdU=;
	b=dQ7uRb8R4PS6SsSm/WrDaj+jxSfBG7+o2SnMkSZh8sn+gveOrsn+mw4Bjzu+H6ryC6Sw
	 W25Bu9bCQnij4Q2771Fx/HIyMDMwmQeCKGJqZK3zVfkuy2IqvT7csDUlRREJSiz6Zb00n
	 VmUYnRX33nUe4mhPiaFUM1+ujltvRwQPJ5jkwIZD5TiQC8HKT2fVT60IHyQXi5xxVGdiZ
	 elusViPaGj5hVT+TcgCZ8eyna2GA+2yQb9CJMlbnP9wBAkLwDcUeuBEN78Jcbvb3F088s
	 dJSNXjkQDaYp3kA3k9BOhDzE3NW1d1UnG7ubhrwx1E0tvp2yCsqKxkQ6Pzs7SCMC77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAnfWPCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5752606A682;
	Tue,  8 Dec 2026 16:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAnfWPCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF40D1F00A07;
	Tue,  8 Dec 2026 16:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745700;
	bh=nB5li0bL+EJpaY45hJlCLVnL0iVGwmPT96n3vb0fRdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oAnfWPCR3JNITr8cvUJXdPxaHbWI5IcvMY+oTJQRbNhn5HuF926YNUSgV1wTFN1BC
	 jXKJvqfwL9sXfIRv1JMsojKkk7YEfslW9P6MTzF8HFp5MzVXm4v4RgisNWWanyssCg
	 kX6WHjRkcc6T5tuOqI3e1/vdguVRNfFVw2Kv6cBjYem4DLSrtiHM9gLaVZwJ1gpQwo
	 aU5zxgvdeEfCaDrcvFYbXSbdA+/qSrcqZrq7PdxUvcK2tGrTZHVqdqDvsRf+WubMeE
	 uxvVwecnaQTR+NsZARALVdZgBTuWPUgMtC3fWZbwyErZt7fctySWhPJP3b0+3owIRg
	 14ho2mrKqOvIg==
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
Subject: [PATCH 01/19] wifi: mac80211_hwsim: lock device for manual driver binding
Date: Tue,  8 Dec 2026 18:01:11 +0200
Message-ID: <20261208-usb-fixes-v1-1-61674379a6f3@nvidia.com>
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

The documented API contract for device_bind_driver() requires the device
lock. mac80211_hwsim uses it for a newly created class device with no bus,
so no automatic driver-core path can bind the device concurrently and the
missing lock was safe.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 49ec2948c68a..0ff5e97fcb91 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -5769,7 +5769,9 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 		goto failed_drvdata;
 	}
 	data->dev->driver = &mac80211_hwsim_driver.driver;
+	device_lock(data->dev);
 	err = device_bind_driver(data->dev);
+	device_unlock(data->dev);
 	if (err != 0) {
 		pr_debug("mac80211_hwsim: device_bind_driver failed (%d)\n",
 		       err);

-- 
2.56.1

