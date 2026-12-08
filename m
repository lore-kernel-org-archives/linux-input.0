Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745739;
	b=2xWZLw6dJqY1AmlfWCc4xtOmyXRpLMebamIu0QaU80LeUeLEYsdFaUPuf+KaunRwhZ8N
	 GWl837owfRjPjrtctTmzCRdVOQSet64oO8LdcuQRzJd87CXzpAHwdACtojsp6EUWR7jv7
	 2Ran0xa1NL/sGH7usNKddc/FAKytmS8as8NIYW6G/hMe2N7vae9C/M/NpEoHiqCzM+DF7
	 NWCi/j6EeCVJaxlW2b08HywsaT2D1yIP7rT2OZZUiw1TZDmuqAIcPbS+msZe18ynX3QN1
	 gW1wz+8lKHrAsJ+DIdNpqRMw3aqhOol2zK8koJuA3wdnS8+QAXpFYKeZV4BMh5XWa4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=/dyempvKqC2hLw40tgyobjuxSjvbz/vnpIvLlXpMnQ8=;
	b=kgIH+6qUjBFJxUVcdjGzV1kt0sYreVXi2EcAAOw50PRG5b0S6jigE7o2L1lra1Pmfhos
	 SerQ4+J2s4tuyLEPJ8MYSwqvMlFAhTHL8p+4Z0fxnTbkSgitLjTmJ4DaKB8NFnBKpNmQE
	 g4ST/U4CRoRjjwBvyH+W3fN/Vp+QktpX3UwZKPDcmJoYhham/vyqvPrKNOIJr91SKE+yr
	 rMpTIoe/JzG27hAhvIqV5Phcb0tLffq60DN2BfXE/ixiSyUJbE3afPQqwX2vqZgK18i9D
	 fHUk/GXbfduKRkvK2bQ493sBCT12uDvgLDvkRqfK3g4jzMKQNtJP7lJVNMWJEFNR3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGvU9JEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB3C606A696;
	Tue,  8 Dec 2026 16:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGvU9JEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4823C1F00936;
	Tue,  8 Dec 2026 16:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745739;
	bh=/dyempvKqC2hLw40tgyobjuxSjvbz/vnpIvLlXpMnQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RGvU9JEhfVqFoAMtfNHAcjsKRtWrL+fNIuDmGxmZPFXvpwtOsisJconnzNUDHB1tt
	 fuwO7Fj3Gve0wTne7fF2V8i6IhVyadDV7d3m+j5/YPZeb12bl0oYjrS3NA9iepIe0D
	 OXIfDTF9BCUqL9Fp5J4EziFaD1H5hs3aMsJGIeLyWsp34AvKwfV1/UUtAUq/zT/HYH
	 2G8/yUFGHQNoPLDtVCnfOv3LJPT9D/oF1slKJr/EQUB+Zf0y7z7Ic0hThFaBu8MPN/
	 7tAEnsKv24uqGNNzs5C7VkVQnT9ypT2GcBiY8QSUjO99b+/5NiEJDAEBzrmtXY5FzX
	 q797NFVTZAaaw==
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
Subject: [PATCH 14/19] cdx: Propagate DMA configuration errors
Date: Tue,  8 Dec 2026 18:01:24 +0200
Message-ID: <20261208-usb-fixes-v1-14-61674379a6f3@nvidia.com>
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

CDX reports successful DMA configuration when firmware setup defers or
default-domain acquisition fails. Driver probing can then proceed without
the required DMA setup or IOMMU ownership.

Return the configuration result so driver core stops or defers probing
instead of allowing a driver to use a rejected domain.

Fixes: 2959ab247061 ("cdx: add the cdx bus driver")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/cdx/cdx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c
index a118a89a7779..0a030bf52269 100644
--- a/drivers/cdx/cdx.c
+++ b/drivers/cdx/cdx.c
@@ -367,7 +367,7 @@ static int cdx_dma_configure(struct device *dev)
 			arch_teardown_dma_ops(dev);
 	}
 
-	return 0;
+	return ret;
 }
 
 static void cdx_dma_cleanup(struct device *dev)

-- 
2.56.1

