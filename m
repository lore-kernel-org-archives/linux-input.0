Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447041;
	b=AfZ7VwQvvJfgaMsNoqeAePe01x8QdozKa6DP4JnJvcknM8OXuG1H2JfL/ShCPqeSnNsz
	 UvF5OZNBh402WUCHyIGrLro6GCpRwtAwNHYJyLC8s/WpcJKsAhtRf66qRk4es3+3Nw/NL
	 I3GgxKLZqSTyfk7O5zRFdtTXxOGk1hYBiPzKBD0nJzWJvHdoJ+cf1lIvQZvIAXx+Y6drH
	 deod67wXMAeJslr5ddJn4Crr9EqgOUcr3gbYzx4JT5uAQcLQWVC+54LSwCYJmofMFo5A0
	 k9q+s9B1xZW7RFAzLbyXB6nyQhw6KJOrhmPVnj3RUp8HjlfSSb+ZEb0s8MdCmRJkySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
	b=058mzRpai4mON2dryzaBeU1AdWFDP7zKtDg+H09GsmefYgDqtNQKhgacFa1t4rlmSdVo
	 snf1XDW5A9hXFi+JXJkior72HiMS6/8yehBcNq4YppFpBzoaazb/+l1hpTA4EejNjNDd+
	 v2GNt+etotvp2aM8GtUGrbAcQNg0P7KllYrSjHY+wPlQxXJKijzQtLrnac0nMJyjntJqW
	 NVFLqV85N45SNsFjFrI/qYs/xzYEnrRvhSyTwjswbSQqzz/bDALPLekyt7WLoLf0DZIaC
	 GesLzMmSYFLBni7iadhuIsOaO+J7qMoDmB3R6rbn4FrM71w4eUv/KbuHF3g7216vsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK9E64vh;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3873C606A322
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 18:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3873C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK9E64vh
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3017336c88.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447040; x=1798051840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=JK9E64vhjPePA8CSVXzxCBm+L+KhZ7DjpsoViYj3xmkT3AauqPQ6S71zjtiiceNILX
         QZaRfMBmsjfzCjQS57O+JUMQjxi6ZdSfWtVmODyyV4RopVY1IUxzyxh/jEr9ZcXJj6Vu
         +JWKP/8JmioIoeIDJREOKSd33QVnJZclMZV+w7NSWh2nlpGcW2wVh0h0D5q3DlvO4gu6
         zaQKyykDHrpCN/Hxtk3ztGT8NXmRuJksxzSba4bTBz545B3NUXDNzOZ0rVGj9Y0WdRR7
         msoccNZLZ/Tat9w0JeN80xWkNOF5xqL1BAD20RZbM3cKPU10IhP0LPfIR1Xh9ga99NQ+
         lEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447040; x=1798051840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=xpU/V3t8fYMaag/iTAFJh8DdiyQ2suAA0PU3HR+JwFUAeMqXlhjlC2eqKT9EI0/9FT
         e3H5AdqjuHN3TxWUAZ9Up5McyD94D5GjyVmMxtEXXHR4puwhUqhUkvduOycgH6LF58sJ
         521Ni+NVdNP0PPyRF1RsxIArTOWPMjic7F3T1KkkwIBMcSU5+e/g0up+wPnu/aAkEuDP
         8wlxJ4MvkqhqbRFsNsVzLHK2ZzdK0658eChQIdpM+0fNkOkp6CGUJlsyZ2+wISeDcL17
         gDZlnM0UkdSCU9kv1j/cOYFkgwWLg6uVESDWYprDFQl7a+8yqO9WFCzJX4yzMJpXh3uo
         feWw==
X-Gm-Message-State: AB4q+uF1VEXltQ2BKXnqEyZQ0CodSeNranhQjGsKvnvkJOm0Ngb/TQE6
	6m3ZBKHFGddzUucBaemMrOAtPBMIRgzFUuQ/MAnhoM5n89yLo0C8be0X
X-Gm-Gg: AZFdTZd38OWDA0iidjDhnju1VaIXnfX8gAFobbhtlDKriC5j1aswPnNFCTmM22Urzq7
	OVX3ffYa5LrDmxMNJ8HzhzfTqSl2P+jHLQZkBj2WY5N/z68YORNaYaBQ3FWFxI7rj8eZBSMLUK9
	LVGhp6kmfYlrtvJU+dPYG/PpulKq4XBc7ci+hPxOqP1FTO3FWKEfL4neaESYxOlNXd+623uagTx
	PkdpVSH2NTH89KjDogAmo63VRgReH0/trJaFlbzjaG1/NyxiRWlXCOg7ZkDZsiYVVSAPKwoXH0U
	WI9HDI0OPUbL2pWQFq2cvbgOcdGlHSEy9mn1nPMBs34pA+/8MvaGWBkFjru78BGJ5jHAu368/XN
	iqHRtTxZKbDFNSlhyLbri20RGSup5FsI30PxBo7vCXQfukmF5FJm6s0h577/x0P9WouPJ79iVsp
	CaRT+fyJnBhoOL68tVl9IYVQ2IiOmdq8AaqjFDeCQOqMqKL4E2D2xGyn8NfkbtYvQZDcc6CsGJf
	rSrlpjxtKtEtNoBP/t/pWsTeMAPL5NRjvN2Ck56ltYMZZlr1iFK7j6uHEobJQhlFZzjOcNYAOYC
	8ZStxTSy4TLlyADMc+Uqd4c84u7DsdBjFBbqhVQde0tXYFqPe5vAOz90OhfIOsba01qq9651i5+
	1oVjCfiazqfTFayR1Utsq0ACsckFfuf5sBUo79EAeXJrGti35pPLa
X-Received: by 2002:a05:693c:2d8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a574518acmr3809195eec.2.1797447040408;
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Wed, 16 Dec 2026 10:50:31 -0800
Message-ID: <20261216185036.4054918-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..e77c55fb22dd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,11 +1749,16 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+		hid_set_drvdata(hdev, NULL);
+		return ret;
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
-	return ret;
+	return 0;
 }
 
 static void hid_gos_remove(struct hid_device *hdev)
-- 
2.56.1

