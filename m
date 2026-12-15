Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332750;
	b=MPQF1AgsFyD7MrSnjdDtUdatxK4KxUt5v9RpPAXuFI6tF1LBekoGTt3AXoPj9T/QxFtj
	 1Eu7xT0Z3bkaEt6e73IekXFsvefWfSbS9QrATYchaZYMmIVajI2prnLCkuG0bOB/Oy5tD
	 tgVAQKbRw2aRnh62Dtp/SuraeOVqCocMH45VmGYCRWbFFKSkBfmKqcKPNkU4xIkyC3has
	 wljsdYgVyNJiBrkCjCcUBw5GLv+fzIoz1XoNMjp3LSYCK/F0i04wFF6xR5k9BIGjQA0T9
	 kCDS4RMbBvagdeJGhlBWAXzc4dkI9tEFYZTcbJncssRb/8QwMhIpDL1Q81fB1NnLIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=7gc66Q9zftyVSZBzvBB7DIS00/BIQCvaYN9ZMmJT9VE=;
	b=GG+eG4AWwSG5zl2YR1umxCXcPRGkxdW31knRFNKh+JXMa3E90KDVllh6/dczcK/G/+IW
	 Ip+87rMWrTLJdcV+/ZzS2+1+FIUw5A4iU+ZaepSmvB2CeK081KRNdyNjKqs+JGGTdmKqL
	 OWFyyAu2D1TbF6m8X7yi0GHZ4JCVZuCWjSBxcuRgYsqpsHoMfDN50rERnTLE1tVb7Lbbh
	 tTxzmYpQxmf2S2YvHmFp0P0MWDRUsfaIjoqN4zwoZ0c7D20oABuvMlirT/UL2RwN64yyP
	 coU6zWe/1woUXHp7uAhQRbNtQUDYgOjiXSwXnavxhei2y/qYOqdty83oorg4dGFM80g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ghUNg18r;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD63606A32E
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD63606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ghUNg18r
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso549202a12.2
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332749; x=1797937549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7gc66Q9zftyVSZBzvBB7DIS00/BIQCvaYN9ZMmJT9VE=;
        b=ghUNg18rW3Yqe3zxGnmVBxl9Ue+ptLBgoHp2nf99fPR+OEBYXd5sO7rG8rOswX9hJK
         uCHZbWoplT3DH3LtI01Z4sKAEF8foWYDfF5VMqwyJgStzJatFOGmGaDxkAgDUYi5MdE5
         G6mdeRduzRDZC2JxoX87yYY2CLfDbBCFbYOMUnJYxT78eczsWcfd7uYcDN+ghK7lLgdw
         1rVcBv5cd270s9XRIs9FCJaScUcIXblgnNknkJ5MqwuojSMqX1p6acJrmGihCw4yrvtY
         9jjx0n3W5IVIZNevhIL4IDctbQPnZZQLH/xir38cju8DDbItl8hqjkk87ZqnIx9ZVVoy
         wxxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332749; x=1797937549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gc66Q9zftyVSZBzvBB7DIS00/BIQCvaYN9ZMmJT9VE=;
        b=XLA4a4LWtoVOKpZMafG2BzYj+H2Y4l6Gcs8eMd0laSkSwopsnWK0aR0IRygm0v7Qks
         SqS5u6Fsd3OQaxULvyv3Zuncjr1wvxh3v6FMrMqg2MokhiK/uzd9DkOFJqUUOqqRj2Zx
         Gnvw/VK9SXaiUp8jHNTsAMXg1G58/u252iUCbywc31HEfZHswWm2u3atiQgJ02PqyACV
         2z2tPDJyCxyhjGy548mfe+cqgydliwOgBez5POQvJJetLpLsFJChc7HrfR87qVs7uYQK
         OB8vhy999CM+euOuSV83Ymfs6+8NtP66OmF0IYVXr1zz3xmDRgPVjbpb+cWeEs7b7gle
         U8JA==
X-Forwarded-Encrypted: i=1; AL+hErESzR0BWwoUu/4xrj2CT/vGvZpBxEBlU1KkPWT4QLbqc4PoJYyOgx0dIDwTPcdD86MV2BXExGW+C7fzaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTyMiU2KOUKCfVnDYFHNBQCMz8Jy75lLhiS4Ir+MYhBk2ujyzf
	2ZJ9tAS4gt5K+OiDMI84RTA9eCCLQbrXrYvMIH13pg8M9zg3fg64vcqrex8bye587Po=
X-Gm-Gg: AZFdTZfP0pNu7Mibxt76zzGvf8xIRjL+kmtfbeyyCcPqCAS51yjvWdgi8hE7aJE4JwM
	tlvdQe8OvfU7evTfZW4CakMDkuW0SvfYrm80J3FzWgZozy8zUZiDld383x4vbIksrcaEGD09dag
	f4jUu+HVorDckbbgIrFXuAJGrG5ivYaIK9G3O4KYuRvZzZKwbUX9BTEkAYjjYp66XAStF9bTCtP
	cJUC8rVXWybOaZl2oAWhXj6lnYrhXQsoVpwzoYHEAJBp7GSXc3dio6XNcBya1flCIYgtP4xyIT1
	C6/1KzdbFOF/ZP4KPBfJoIF+xq/tJOwNfx5XpqKuxSqatjwiBKXekLOIh5rZymEAGe3z1BuuFHx
	8gXdLWrRRnPgx78SJSCAZ7a2rOSAoZ90E7sP9nDoFa/s0z0JFlDj65vutLzVEem6HsN4uIMo/RL
	19+4rMheCDFEHuSAeX9hmLkg9fKVPPDJiIJT8RxIqPTeqMV1Of1IzPYTRK0t9bFNc7z1iYUByc7
	EbFiM4v00HVgzHeMTb8i42uG9uMR1RUiZmjntaOf5E6KlMlwOjv5G4DhXJ9gE6RFnvC+5qKXIpb
	SdsOWxjO1B8DyhjP0xM+ThNGINF3y0JqSMlEL7LOm4IpbLamGnsClOaRt7FVs2+/eY6zUOp+quT
	8onFv+ALV3pUbZGklYFbnHDixWQiUcr2aOyB3XA==
X-Received: by 2002:a05:6402:1953:b0:6c6:d0f6:ae3d with SMTP id 4fb4d7f45d1cf-6c6d0f6af3fmr2703887a12.11.1797332748751;
        Tue, 15 Dec 2026 03:05:48 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5807sm3084318f8f.22.2026.12.15.03.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:48 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	linux-input@vger.kernel.org,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 2/9] HID: i2c-hid: Use designated initializer for hid_device_id
Date: Tue, 15 Dec 2026 12:05:03 +0100
Message-ID:  <a4cb8e6666615da6d826ac9ec72bad5ecaced82a.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1056; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=2RXaV2wElf0/r3yRjTsgTRrhoigZL6Dj7+khKp/Q61c=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7kAPgy/nD75ZiJpObOxgLQWy/gg1/plewFs Kss5ecSFlGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe5AAKCRCPgPtYfRL+ TjF7B/sHQPZyN+OMlfocZo99vJkM389oMnvrqbvklwf7K9lE4/hAuqXbFBfuKdmKig8iD+a7DOI lIVKaA1cpbc46hgRpo++3T6Yk8QO0O21GlIhp26O2opAxNpGLccZxsxgy7hHuBl7whGI7QZa4UL OwusnAgeGCD830rVoBWaMb6lCxgfSS/0MZ9kbBlt229amQhxiBin4gQdBDvZcvCN60GJiaDk0eg 65nbZpziaOuhg8aiBmkaVb6T4BRmwzGgS1PmwNrpgjH/8qgndN9ld+S9fLiPZwumxMbhHPQvHJJ TioC3FZXVMppu7z9vNGA6q46yoba2BYU1VxWCcOsyzuEvtth
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are better readable and more robust to changes of the
struct definition. This robustness is relevant for a planned change to
struct hid_device_id replacing .driver_data by an anonymous union.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c b/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c
index 83b9bc4b02e6..c1f81154f6ab 100644
--- a/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c
+++ b/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c
@@ -419,7 +419,7 @@ static const struct dmi_system_id i2c_hid_dmi_desc_override_table[] = {
 
 static const struct hid_device_id i2c_hid_elan_flipped_quirks = {
 	HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8, USB_VENDOR_ID_ELAN, 0x2dcd),
-		HID_QUIRK_X_INVERT | HID_QUIRK_Y_INVERT
+	.driver_data = HID_QUIRK_X_INVERT | HID_QUIRK_Y_INVERT,
 };
 
 /*
-- 
2.53.0

