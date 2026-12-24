Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.109.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128011;
	b=NrERnGW1lYIZXCJMdNwtwvEo/WuBO4mp4av8vYAgor8ikeB3PcmhAZrY/6SRjBBFuyL/
	 EqQjc11cSLx/UvqX8hA66dnkEmM8RXlwlm1Cqu4S6viroecu2p1ftyKX5fzTc1nYrPVW5
	 ai0AY2aXBupMkbB7yZ14VmaSGwhqH6xBJLkul35ua8LV2yQzyVtV2DzJcveMRo+j39/dA
	 hywbY9xOy006uLH5ZHcfjbM+rQYHGnKz2xvpmehcO73PiuXCQXqkizK3ZV4CLl4aLvD4A
	 ThHq6VLyrDvr2JOXLmetX5y6LYMMFZibRHgYHMfUPADjgad1xNrxGxed2C8VNfm68oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128011;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=0fjJg22ueMBhoJSe2+vsZ5+opS0K+AchK2udGkW2ajQ=;
	b=uCHVCHCUXbtXyQHtl6INSs2w+BLgUaiO1v/9ppmTSiJ8lOo/zGeTW7LwjgxMHhZZPyv3
	 4JZdMz546szlbjQvcWCAEjoCX1Y6gJ5IGA+PkUyhgt195S6iKYVNu58GAghNvo5ZNzzjE
	 Ro5+oxxUsaYa79pXtSRFr9flTrARV5RxWdBCTURrJ684NjKmmuAONi6malQOoYhkcBsQE
	 8TsZ9uZdWl9ViaC0OjEIcOfF5rwH6SjxJ+LfyFo15B+C7Tt89Wesb1truRy9VqcCYOUyk
	 Zme2OflqQ6GO/iblG1z5fyoF0Qud/Pk0QbgK8YxTU3xLDuLAn5/677gKunZm2bvViCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tonguechaude.fr;
	spf=pass smtp.mailfrom=tonguechaude.fr;
	dkim=pass header.d=tonguechaude.fr header.i=@tonguechaude.fr header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=TmDyP+tZ;
	arc=none smtp.remote-ip=178.33.109.247
Received: from 5.mo528.mail-out.ovh.net (5.mo528.mail-out.ovh.net [178.33.109.247])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ABB606A322
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 16:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2ABB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tonguechaude.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tonguechaude.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tonguechaude.fr header.i=@tonguechaude.fr header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=TmDyP+tZ
Received: from director6.derp.mail-out.ovh.net (director6.derp.mail-out.ovh.net [79.137.60.226])
	by mo528.mail-out.ovh.net (Postfix) with ESMTPS id 4jwD8d1WQwz64lN;
	Thu, 24 Dec 2026 16:00:01 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net (director6.derp.mail-out.ovh.net. [127.0.0.1])
        by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <benato.denis96@gmail.com>; Thu, 24 Dec 2026 16:00:01 +0000 (UTC)
Received: from mta7.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.0.169])
	by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jwD8d0kfDz460n;
	Thu, 24 Dec 2026 16:00:01 +0000 (UTC)
Received: from tonguechaude.fr (unknown [10.1.6.9])
	(Authenticated sender: evan.challias@tonguechaude.fr)
	by mta7.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id DB549B81DAC;
	Thu, 24 Dec 2026 16:00:00 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-102R00432d1de36-43b8-4ea9-8241-97c05abbfe18,
                    0A3D07C8A05C9FFDB4520229D6F41A5590FE4315) smtp.auth=evan.challias@tonguechaude.fr
X-OVh-ClientIp:77.197.47.79
From: Evan Challias <evan.challias@tonguechaude.fr>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: benato.denis96@gmail.com,
	superm1@kernel.org,
	ionut_n2001@yahoo.com,
	linux-input@vger.kernel.org,
	Evan Challias <evan.challias@tonguechaude.fr>
Subject: [PATCH] HID: asus: Accept retval 1 from the Fn+F5 WMI notify
Date: Thu, 24 Dec 2026 16:59:55 +0100
Message-ID: <20261224155955.111196-1-evan.challias@tonguechaude.fr>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 4720053884783782792
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTEwHfTtVsZWONujuecTab5gSPPa4zUbrbQAVsz5XunffHHaHwnwprajGKD1IY9Sme0Ci93T16FMN6SZWmo4/W+0/N74Wek1C8FjpqVoBQGa6yA8rXxth95CQTaJJp6xOA+vVVPlw4PIYTghQvNin0N6J9QTjZA4DTZpG0P2OjEY5PqovdekGmFL7fmyl6DrIRb4v0yximpz+IUYB8fN+xXFBWheIlum9YWVZ5jpeUEedZtma/AkDzsjalLWt04Q5tvaT2owwBWlrdZ8ONO293kq7uR2F+XnGzKwtdqfuyeTa/gIICdwq5wdtVhPw7BKfHinmyAd6CKiS9jCpB75A+CuRpbpt52GXmAp4sS1qykCXxkS+zMTtFisU/XU3CsfcGFpTEPQrH/XDWxxDOs4ooMAabCrdWzvx0h+BSn9tTGwsHaA+j8qk6rjDvS/dNnL6RnoEIVQLCxycMlFVovMRcZsCkBzE7uWXgrmvJTcd4kuwJpHUeK9Sq4Det59Mkazb2OWQTZ4V/6gxjOefbTp/As3VgfKM7gmf0BELi2Tg0UIe+giGroeBctTKBbqhevzqryDik0CKItFL2xDtLeZZbzV+D2xjIUnP0J7safK+IPGISpy9Vrl6JeuQDZQG71kwjLAWlVQ5PHBM7FFsVCn2vmG68tdFJ3h07x+kNjsTdhRWQ
DKIM-Signature: a=rsa-sha256; bh=0fjJg22ueMBhoJSe2+vsZ5+opS0K+AchK2udGkW2ajQ=;
 c=relaxed/relaxed; d=tonguechaude.fr; h=From; s=ovhmo-selector-1;
 t=1798128001; v=1;
 b=TmDyP+tZfnXX9eEH0wRdEqcvDn/U1/Q8RQuPV50Uhp2wIxhUcK7qMaWYa8ndmk7IRCNGJR7k
 PPFfgrWe5XrzDAuWziIKImP2UHyYZ8QjJPVO7cLbeS+ohOWUXqIfS84OmJAw2bWzzFX435I+fuH
 WaVphOo3+2DWNvx+yVd7ZXzTaUHMZyk0R0L+LiQOoMNKlbEkVeASlyHlEOFXwgJlUuFF1u5afYx
 2CjfTYnYvRRuMPWLL/AVht33OqSmMEN8vOZGIf79HQb36T9iAJZd6eSlT0uZeqYd+jlHL/caCnr
 i7QyFMjf4uuFDs4QkTr/zxTFBvN95rdRb6gGFhtTZ+fMA==

On a ROG Zephyrus G16 GU605MV, pressing Fn+F5 logs two warnings and
forwards KEY_PROG4 to userspace:

  Failed to notify asus-wmi (retval): 0x1
  asus 0003:0B05:19B6.0002: Failed to notify asus-wmi: -5

Profile switching still works. In the DSDT, WMNB/DEVS passes
ASUS_WMI_METHODID_NOTIF to EC0.SKEY(), which emits WMI event 0xae (handled
by asus-wmi) and returns One for known key codes, or Zero otherwise.

Because asus_wmi_send_event() only accepts 0, a handled notification is
turned into -EIO. asus_kbd_wmi_fan() then falls back to emitting
KEY_PROG4, which can trigger a second profile change in userspace.

Accept both 0 and 1 as success so existing firmware returning 0 stays
working.

Verified on a GU605MV (BIOS GU605MV.329) on top of v7.3: Fn+F5 cycles
quiet -> balanced -> performance once per press on AC, on battery, and
after resume, without the warnings or KEY_PROG4. I do not have hardware
that returns 0 to test the other path.

Fixes: 1489a34e97ef ("HID: asus: Implement Fn+F5 fan control key handler")
Signed-off-by: Evan Challias <evan.challias@tonguechaude.fr>
---
 drivers/hid/hid-asus.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df5400..2b701ee0b113 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -264,7 +264,8 @@ static int asus_wmi_send_event(struct asus_drvdata *drvdata, u8 code)
 		return err;
 	}
 
-	if (retval != 0) {
+	/* Some firmware returns 1 when the key is recognized and forwarded */
+	if (retval != 0 && retval != 1) {
 		pr_warn("Failed to notify asus-wmi (retval): 0x%x\n", retval);
 		return -EIO;
 	}
-- 
2.53.0

