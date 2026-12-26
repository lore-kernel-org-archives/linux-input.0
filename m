Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326389;
	b=CU9h+/FAleDXiF2lZa17k8IptMrmyeTnmADLe7e73DCrBjfMBr0FPXwzp54rhnQANoLQ
	 +VmNYAhtVVKlNMSjDKdhffzSGl2+L6fFse5zWn1qkv+RXhmiaOeCDT5URgTlAOnAQjpKx
	 /CKtfl6O28nhtRFq77z2yJ5YTGB2QhlMWtE8zDckK9nhxGJI84KNCnG2Uk2mwCfZMXPX7
	 cQpTl2m9iZ61OxCFnu9rqwhxTnnVUv5UDfrUTZx+5bZ/7KNZLLom6TUW06JOJffhyKaOB
	 csqOk8VE/0/kwJM5BZVGFvQMyqVaTChd57NmB1zYlOAkrotzo9EkO21MOUqrMhNJhwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
	b=HllMnWvNT7NJ6btFk36a6exFAxvZSZU0ZAQJzFGDBl1FeutkPmO5fmWw6pVITF0RCPF2
	 hv2bapMAapYARbIRovNenIo9V8aRm86rOT7UXVoaD9D4kMJe2B+vsPLHkxtSxQxIe3wXP
	 bR6rtYz2Z4DxV9iktJ6gVLf9ZtmE7ZrEFUAYCvMhcR3+YgUQzaabxyfw9X8TcVcjKtbmR
	 0PucXxx9remGikMJoyT2CH5ypG36Wh2cII6glrz6iUNG4QQaKf6C4Sgc5NgjhV/+D+EVo
	 fp58u5nRKpyIGfeXTdA1fkjHfzkUGNT4yvE2u6++eJk8qH1ORRJh0Sv3j8OLvo+uEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPRoG7nB;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD726606A32D
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD726606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPRoG7nB
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5619073c88.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326388; x=1798931188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=SPRoG7nBocqJ9cSEXOwdqcVuWwYtW+Z+h8UdrNAYw1kWZjQevfzHDZfZzSW2R5l+BM
         gxJ+197Tj/pkTH+cWznZ+SB70mSy7OfX5eA1gn/4exvQtRJbHRadn3g7x+5zzU2a8jLf
         m6DqMduBLXpOpeswBQ7HHLkIE0Es6wFTyWEukqCqwbX08VzrpyWZoZRr9saaStCberHJ
         Z0eCzKq5aR6g0sROBAtZ715jqK49JhTY+b0dIyBngkr5tmt5z/wBoWD5pvWWVdIhSnTr
         ZPhmkB2rALr9VOtcgibWfVSsG80jmzitME4Pdx/wWdOFimWfYErgFJxr4Y9hSqjehVGC
         1RwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326388; x=1798931188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=qG9rt/GpusU+bsNolavRAL6BKhao13vtltcu/3r24ikVJxiZ/zY/JAZ5L3LDAVz6y5
         zVH/50/zXd25w7+ptvlD5x/ZUoFS6htIXN6QT34g5B9FEEqN0XkXhVOam7s5qm6Lvb5R
         T9WctOcqR/kQAMyQdb+5Fimm7TPKjduTZqJWkNxiL2aIjvjkY4g32yuJa/ikLBG9O88p
         2b8DzmhHDXOu0ce43IHBfPn6Yi9VAKk8KTA7DVfALmq3NmPx2FCd/3JTO7BXdmflvR6p
         ITBbxGsJzGFg98MX57a+bSv5+7a7aRpp7eHJoMtVWPg6riiLUXB/9Nr9vw9iKQVdqbce
         F9hg==
X-Gm-Message-State: AB4q+uHFr4dxWtUP2eDurg64kMwRCRsYMVBImf0BIfa3m9MUyKhgLaz9
	3UyIvU2j/57w6BCfhJa11EDnN70qgaIJNLeuy4znx/z2JfxFr2QysZP4u68SxA==
X-Gm-Gg: AZFdTZcly2TcR6WwisHxDVYuI73QzlBTcJoJJfVdRAQi4jNmJDAxtG/f44KC8LmuRlf
	RQehI0Oyxrv25H+dtecqBdvz6/XEoxdFu56rG46Pq7EnedBJulV3JAtKAVnsv25k+DZx7AcpWUy
	2akIcoe2JB2mtx4D7Rkl8890PRNjbKri1xqurfb49UvS8kwBNsRVM7/3F+dNyrXFPy5bzvZJky3
	XHb5Z0XWJsF2r9AnyYDaYcBcZdoOTJOSWzQ26Ci/NEk4G8DdPDWtEmTxtqqCeYJ7Sach7lQSri8
	Uz+wxDYEwBUaQ0/hr6scgEpv5vIiuquiLN3YqbPfJOJi51udybLusPynfzIOcpC0VEiaaSam2uj
	WcBpSoevZGMh468lW5akF85z9LiLpWqGbIhuepGde6pTq8M39zO6XREC1SkKx2rK1WeTi4/EK49
	JQFrhdFV+j3TcXfQLY9Thv6P2MskU6OKMdA9em3OsgshuBfPh4iTmREO4DusnWzQgZoXWjPNUpO
	9zyw1QsiRou9EqgQnwrhhYR+I8vlD8SjPDeG+jPr0h4QWH9Cw+W3fphWDKkc/0l0gYImkro+LMa
	ynDh3EhfIAV0IT7PaeX/K2eFyYTuI+72MjYG5/fTqTeXtQi74cnMb7FkUjmRfUgdBKpp4meCrmt
	gjWbqc5WhF10//Nbp7HFoO1c99Kshm75SxpaNPw==
X-Received: by 2002:a05:701a:cc58:10b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1c9b8f0d488mr14039193c88.18.1798326387659;
        Sat, 26 Dec 2026 15:06:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
Date: Sat, 26 Dec 2026 15:06:18 -0800
Message-ID: <20261226230621.1562985-2-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

On ThinkPad T490 (LEN205b, TM3471-010) over RMI4/SMBus, short taps are
missed because rmi_f01_config() writes 0 to the doze holdoff register.
When platform data does not override doze_holdoff, rmi_f01_probe() reads
the register, which returns 0, and rmi_f01_config() later writes 0 back
to the hardware, overwriting firmware-internal holdoff state.

Skip writing the doze holdoff register in rmi_f01_config() when the
configured value is 0.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Reported-by: Naor Livne <naorlivne@gmail.com>
Closes: https://lore.kernel.org/r/CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com
Tested-by: Naor Livne <naorlivne@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d7ed463f74e..8871f85437c4 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
 		}
 	}
 
-	if (f01->properties.has_adjustable_doze_holdoff) {
+	if (f01->properties.has_adjustable_doze_holdoff &&
+	    f01->device_control.doze_holdoff) {
 		error = rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
 				  f01->device_control.doze_holdoff);
 		if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

