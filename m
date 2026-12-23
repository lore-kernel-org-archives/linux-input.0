Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046664;
	b=WN545sqNsXud+OkcVEVIB3YKaNfhSuHMX/8sYjtOB1ismv4lkWRT8qzhi3NgCaS0UEL4
	 m/7CTNTkJ+ruvOVLU1KuuwWYMsuyqi6ODDDe+TF0yBEvbNwD8tJ61kivo/eQmv05mIdQm
	 D0kLSW2fH1m0kF//AJAU6U+4USW4X/cD5Ai/eEDPoWlZw+r2au6z3ne8KOcPQGC5mGqCt
	 Hra0biVfPYrWvkecQ+QykVhGCyVBVbPgGavOlZkrMBMZSblj12/qe4Xiyi8Qa6S1UeVUX
	 daIg1cOqqSVXlQTabt1HoMXHGdH5MhjX3WtzT4IoWk9/r6Z60TNhGOylJ/ECTUdmfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLiIwVCxjoYt8DUa1pb3G9dODo7giIu3trhgKxiB5bc=;
	b=imMdweYqkceb3DHM2EpOlaxWfaUIm0khACaDo+1gihAbZJUTN30Oiw/mX3kJZPZYq6dD
	 ZkXvDqVudbDiHD15rZqqMQY/QGzePC0IKm37gisa2Ba4CqayjMSKhqvUbK6nCo4YhsTAJ
	 MOcNHMiLZNCO/99c97+wRpZsAqMt7dZ0UffRQFDj7xjyLIPAeHmea52le0ChRpntHiUmP
	 ToIwlkbrbBsb25g5T/2p+gnS3Vu+6dGQ/xYNWpLeiNIISgC/RWQKFH00ajp7NwGc+4tWt
	 3FEE5pH1Hj79K4j0DtgKFDnMR3QrT1r9GvYXrap3S/oGxWLZcM98SNZ467iX01pwSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dlKczj20;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BC3606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 17:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dlKczj20
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce28383aso1314707f8f.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 09:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046663; x=1798651463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLiIwVCxjoYt8DUa1pb3G9dODo7giIu3trhgKxiB5bc=;
        b=dlKczj205RQKd73aIM1cP5wlOJU34ygus56o3r3EJQUKQSce//S8OEKYfBoHcmL//l
         vquxP4iMCZkLwOcz+R7F+bWA5RUTfGAvc6s4xkEpJ1oJLWiOxeajoF9zJuqaL2CAXtEG
         Vhv6Z6fhCB8cE67h+c5mXIkrg83rK2nEOQKdk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046663; x=1798651463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLiIwVCxjoYt8DUa1pb3G9dODo7giIu3trhgKxiB5bc=;
        b=pOQgH+yK2ykQOINC1YKgnl6WmJTQHYHFHIyyPQOCqDMXueJmWaexk72EpJ+KValusy
         48oHGigdfSK7KLp23+W9ZQYIfO0GB4ZcccLoM6OQNZLDR96edkKpjTTTZpLW1jyvdwwa
         zc3rSFLFgDw12nn4eB5yKQZFmwpptCupR1vg8boWFvnASfGpLg3tRJXd5uroQ6V+sjoV
         wd5T4A6u3OJEt2LTfqQIx8rZi2nN+uHdaLOC58O2umTPu+PekjNn8Q2MJ7Az7Ez75mVZ
         IbYS07OWE5Vr5R+55oVRaxOfAW7LGzUatzw20eCbHo10dCBnxGbuXoD/GJLG7/nuxP2s
         8Qqw==
X-Forwarded-Encrypted: i=1; AL+hErFFiLcdXTUwL5eIVRjKw8gjNc1OPo1RcQKtxA7A+6OsHN7LKHWLT2pQ+e46b6wDAEBnHCzHWc1HHnhPQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJCPIa9OzUO4E8XE2i29L7Z1KN0D0y+Z3FimvPulLG7liR+34q
	IwAWDDWnFzRmJS2e9HtuhYO1Et04v/jyVPVYvMQCBNwklNKqyddultgxziXa3tRuqOo=
X-Gm-Gg: AZFdTZfirR8CqKqQft7rpgUn4w4EeplBvTu/u0gIjG6TFaOevGg5LL6vk83ZeECE89R
	tdjux8KQwjBOUoqyC/9silMRdGQAVVdtjW3W2UKoPWG6ndlNReEp8JOy13RsnW80TtdDYXpO+YS
	aQ2kStsxVPUGac0lLToHXAxsjux6UYQmuI9jUcdXUH6xEDcvEaNFEpkPY3ztk5Li2LYyIoforwO
	oiShLoYOuEyXniEM6MYB/27rKAAwywv2ytihnj97hMeadIjJFiET2ghLxeeGfd3YAlcOVXVlNY0
	Lj04ps15TqSouM3iDO5+7NOh7PmhuZHPZbleawOvzkJ18L5hdSIeQ5Oww8QJ4GPiJb5L7xAX1gB
	wZlF7lD+Ox8HFijiumdbsqdjNzApXE179JpKTfupayug0iiJWKtfbXTDHhkssw2N5R1S0BdFj/9
	MvxM3ReHgtMGU9hIBbx0qcGYh1vKqmD1LSP5mnjmqzodvvAdXFz3tH21Cv63s1xi+TCsqzW6fPK
	HB88jg5FDYrgZPwC0IrvhNCk7EyaXd5/nwedhwxyezhMIF4MBSyzLA01s9w/2oIWotuZ56DnYpV
	8eo/16+3EsFJFUwtgCfIyWdXUP7ebaYW/6bTgoIxmwKRHA/Ye5KOTJ0WzLEuV/5BDzoGdBbnKM4
	QkihRtxsAtGVJSOU653gwAhTqcLO8NRSD0t7sRhAWG0fTRptaLlUQ1d/3Jk6R8/CKXcM3Nn4gBG
	jy0vAd+5zr75ROCJvSH8vNqQiV/xilF0p9rO7ewo7BHAN6gGUvyW0=
X-Received: by 2002:a05:6000:184b:b0:4ef:f9ac:8c1b with SMTP id ffacd0b85a97d-4f005ffb9a0mr12873712f8f.27.1798046662831;
        Wed, 23 Dec 2026 09:24:22 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:21 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Simon Budig <simon.budig@kernelconcepts.de>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-input@vger.kernel.org
Subject: [PATCH 2/3] Input: edt-ft5x06 - restore report_rate range checks
Date: Wed, 23 Dec 2026 18:23:59 +0100
Message-ID: <20261223172403.8502-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

On M06 the report rate register accepts values from 3 to 14, in units
of 10 Hz, as documented. Since the attribute limits were widened to
0-255 for the M12, any value in that range is written to the M06
register as well, and 0 is accepted on M12, where the range starts
from 1 Hz.

Reject out-of-range values on M06 again and raise the lower limit of
the attribute to 1.

Fixes: aed5d0ee77c0 ("Input: edt-ft5x06 - implement support for the EDT-M12 series")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/input/touchscreen/edt-ft5x06.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/edt-ft5x06.c b/drivers/input/touchscreen/edt-ft5x06.c
index ec4aeccf8944..5bde2b4bbf0a 100644
--- a/drivers/input/touchscreen/edt-ft5x06.c
+++ b/drivers/input/touchscreen/edt-ft5x06.c
@@ -475,6 +475,10 @@ static ssize_t edt_ft5x06_setting_store(struct device *dev,
 		return -ENODEV;
 	}
 
+	if (tsdata->version == EDT_M06 && addr == WORK_REGISTER_REPORT_RATE &&
+	    (val < 3 || val > 14))
+		return -ERANGE;
+
 	if (addr != NO_REGISTER) {
 		error = regmap_write(tsdata->regmap, addr, val);
 		if (error) {
@@ -506,7 +510,7 @@ static EDT_ATTR(threshold, S_IWUSR | S_IRUGO, WORK_REGISTER_THRESHOLD,
 		M09_REGISTER_THRESHOLD, EV_REGISTER_THRESHOLD, 0, 255);
 /* m06: range 3 to 14, m12: range 1 to 255 */
 static EDT_ATTR(report_rate, S_IWUSR | S_IRUGO, WORK_REGISTER_REPORT_RATE,
-		M12_REGISTER_REPORT_RATE, NO_REGISTER, 0, 255);
+		M12_REGISTER_REPORT_RATE, NO_REGISTER, 1, 255);
 
 static ssize_t model_show(struct device *dev, struct device_attribute *attr,
 			  char *buf)
-- 
2.43.0

