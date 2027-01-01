Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814035;
	b=Tkv4LE7FImP5TJ6YQSgVRZ0C8ABPPMPQA7bfTu8usG0Z49sZzcGRulaLSjr/zWixc1Fb
	 etpmINWnAlTlOsPjO881s0VuqEwHivMVm+Du6rcDF6Kq7xgEzof3lm0HawP2V+WT9L9b7
	 jVD0yyiDIzWK4hmf4MF3xwekoybNmwxnOHjwke7ukx7Qe+2PxpdNtphT/EL0NaAlRIhmu
	 jr7/PocMVKz/nGUh2hOuV+FehxnSCNvP/f+UUJRmO5/242+i3ERfQWKtoDeOAN//MuV95
	 QPHlMIsbDLFuxSJ/D+XuiSJ2s8CHDo+AjNx4aNmkIp0sJS4sej5xf6H5bGb672OpCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814035;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=JuFPE0d9fmU1/aHEr3ytMOGp9uF2rLFoENEG1fUXP54=;
	b=Pwp9CvPAGEOOZmMNzQho7dIyZY1gbRdajZSmH7WOT724Oh+Hm7Jpc+8VF3zrovoSOEMt
	 cGO6N/r6hn87CTW51vktHLU7D4gNRfLmQp9rbOKZzF9ESgSwIdq4EXHwOjFwHSi4rTPeB
	 wuCUJL1grm1xKTmTV7K036BNe+AwhCUrcVl31ZIghdX6OHHPtrryzRCpmSsIsjsp9AiI9
	 gJmHtHsPp489m8XnImk/5dSMeLADF/Tp18C2I940/LaVRhpjymPVJE6YH/x5IVjnkIP8R
	 rnE3ntj9OENTfANB6PQnrsTu+85uJzxFjiUyTjpVGLYqEzURZe4wL5f/1cDjH6jpJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b="BUf/2lG0";
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDABE606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDABE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=BUf/2lG0
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0B4151320F7F;
	Fri, 01 Jan 2027 15:33:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798814033; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=JuFPE0d9fmU1/aHEr3ytMOGp9uF2rLFoENEG1fUXP54=;
	b=BUf/2lG0lErAcgZkRwOix45ucuW4wUKMQQKu+pIcag63wFFJuLl1GRR/btI2pu0OVk6Kjc
	ZUIO3bjfNg38FSKXmPmYQtBB9vRLgtiDAIzK9dM0EVaLry76REL6xOM3ll8yNQ08I8vvaw
	/S9Sicsn1EI6wvUks57o+H2WCljl30UCXDwKs0pBf6SK1ASciNxnr0VL7PiS8ZWTUzV4Ru
	rKkVBkPRVtz7rl+rkV1BRe86+GygRpOcDkmn4zsExOFrx3y2JsU5NbeW132Tc7atKhiW+a
	A4BQhWUVVdDU+ghB0SrUHLhrkmaUgzi39m7rdFVIar52GfmnsKZVV95MmYtHOw==
From: Nikolas Koesling <nikolas@koesling.info>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	arthuriarleydev@gmail.com
Subject: [PATCH 2/2] HID: pulsar: do not report battery values before the first reading
Date: Fri,  1 Jan 2027 15:33:21 +0100
Message-ID: <20270101143321.11449-3-nikolas@koesling.info>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101143321.11449-1-nikolas@koesling.info>
References: <20270101143321.11449-1-nikolas@koesling.info>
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
X-Last-TLS-Session-Version: TLSv1.3

If the mouse is unavailable when the battery is first queried
read_power() returns success without having read a level/voltage.
battery_get_property() then reports the zero-initialized values,
so userspace gets a capacity of 0% and a voltage of 0 V as if
they had been measured, and may treat the battery as empty.

Return -ENODATA for both properties until the first successful reading.
The power supply core omits such properties from uevents and does not
log an error for them. Once a reading exists, keep reporting the last
known values while the mouse is unavailable, as before.

Fixes: e55cf379e822 ("HID: pulsar: add driver for Pulsar gaming mice")
Signed-off-by: Nikolas Koesling <nikolas@koesling.info>
---
 drivers/hid/hid-pulsar.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index c3f5cb60fc16..9b5198f03232 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -384,10 +384,16 @@ static int battery_get_property(struct power_supply *psy,
 			val->intval = POWER_SUPPLY_STATUS_DISCHARGING;
 		break;
 	case POWER_SUPPLY_PROP_CAPACITY:
-		val->intval = drvdata->battery.level;
+		if (drvdata->battery.last_read)
+			val->intval = drvdata->battery.level;
+		else
+			ret = -ENODATA;
 		break;
 	case POWER_SUPPLY_PROP_VOLTAGE_NOW:
-		val->intval = drvdata->battery.voltage * 1000;
+		if (drvdata->battery.last_read)
+			val->intval = drvdata->battery.voltage * 1000;
+		else
+			ret = -ENODATA;
 		break;
 	case POWER_SUPPLY_PROP_PRESENT:
 		val->intval = drvdata->battery.available;
-- 
2.98.0

