Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014641;
	b=fAyJSy175hdmHCPgf6be9DZoBWnqCbGNfa0ojTUT+yVU89M5YjsP4FNwAa1w6Dr88z2e
	 Psdp6DwEm+BPuPFHbd7uSo2ntML053eBgx1pr3ooxnjCkJlGWj1E5dlj0bxF2s4loPOdj
	 FmULALXg9u3k0SKSaW+lbTvVzmdD3o/Qs6GVI/CTGGNe4OksGSBH7r9kPZcF7+Az5S0EG
	 rGxx8uioO8G+Z5WacCRDs2sbHjnCn7yohikMOxJMaZifol7BZ0dfko8yREIBk7c7/Yw3r
	 Y2JLVfb1lfpPKbcI3g9OiIa2Wa91xFxPog+AzNQJK/82Cxa5KzeqG3sG6Xmx+zTTX9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=si3oyK58BsyUbuMjHfsB607WTYC2FY5pB85HeIAtZ+Y=;
	b=AqgwuPNwKXz5ej5udzh2/Sxvjh6VUBt6BMcIQqujJYjdzjR6iPvYcg99oDDKkLtO61WF
	 YaAzPftpvqDKxQlEop5fOpKtKL1lPli7jJpTg8DHgXenLKy1crh6PJ1l2tLLHf91gDMVc
	 I6es9Ig0x3lKFI8fWoY3ss2r0Z3GGDTU8sQ6z3b2AkzSizmrXfJyObbkZxSH5B99KjXYB
	 jjVBylfLLqIfZPs/FQGOyUDy43hwSk/0JD/DOSrjN5Hir7rGFqNulTlTUhApAN9r00WDQ
	 EfhKMaOSGDoRDNZpNDEDW7snz2UPeHkz7nkcJpAiH4zRi3mZXSa65buzZATF4cCCw5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgOdSZyc;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2DB606A325
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 04:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F2DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgOdSZyc
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so1373081eec.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 20:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014640; x=1796619440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=si3oyK58BsyUbuMjHfsB607WTYC2FY5pB85HeIAtZ+Y=;
        b=dgOdSZycrd9PdTEY3L+GKWgCIAPIYxaO1rlVy7h7zQKNKavlHpExUMhvnyut1yukKW
         synOKZ8jmMQ0uKQR29TkZumrcFFfpopwCa0cbWZR0vXgaNM/wrhRtJ6GSPp1iinyrvwq
         NBsI5Zo0vU0Z7/79bwYdugzvfvH5KReDrafsYfgnE+0UEc0xTArs+vzsArvViKTzBcfW
         2syy+aIKS6H/GrjJDf7gYmftTBnEZnaMe/zvVERKl0qhCSh04LAZVTk3/zvtdOa9OV9h
         IgGrT7R55t85gmFpk3Aoz/zhaa0gVfZYCps7cEsYJouqKvQ13U/78Ccv2CfSi3IL1/Gx
         UiPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014640; x=1796619440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=si3oyK58BsyUbuMjHfsB607WTYC2FY5pB85HeIAtZ+Y=;
        b=vnLqPhubPfFiIOJYIhRrqvinSn7o/USeH1Udg6u+Y76HPS7r9kUJaQmFUMIAzAl9Yy
         mgLExEtnGgR/ACTbidZhrHriqTLhpT8Sb5qPfLRYx5FMpkBdBjNECEo6lLMYktjciWzA
         A1A5TkimWv7xWBjIID4zo85f3aDbc4fol1OvuH6w1SDBgVrvHhXOaK3wOne/254ZGUBT
         70nnafNCmwg0k0Oft9PNjY1hBLtbbambQfFlBGPqTDUhorRKoL0t18zpNTshY6qH2oSg
         owbzy9e76Xl+pmm6OUD97W/ELC1IS2SKPEznYRC0ovZNYPBOgGTc6KbvFA8OBNxDbILL
         iFYw==
X-Gm-Message-State: APuU4Z8gZuNYZ4KNRg8N8P1q2SLPPDaxngIxKvTXugtS8JPo4PS2pQZu
	rcgJpQHK00VE+MDiutv39Rx51CimJUhgB5C391JssUbbcSvpHL2S6rOy
X-Gm-Gg: AZFdTZe92pm4vx6tcxnMmHXMI8YctqClknQRsus+YGqlo5pKOHd9BSZDzX2L/g/n1Yn
	O/08jiF345Wt0g5+rarUBZJGu63ZN4NAhjU/cAbYv6LdXAdQOqVhfDzU/XhoqNs6hM8UvgjZbZW
	8APShYO/Lx6Jei8h4usvZWIAkjgr71LQ32i1EeYx2R79ZVXqjJTv4/Vol/65Hx1dZWzCn0CINtk
	PSoOKTDxXhnd+BIHJsSQH3fSQYCMfUORCuuUlb0XY/HDUQoDcVSdIu4bIevZrck0ESV4SCTyVPt
	S+35rDO0gSufBOuHNUd7H+agfkVHpfrIfTvX+j7c2JbrZiKHm0jba6mbzYjKZ3jri6PdTCjbqLC
	Nw9UVlhFTy9sAYWRLt6M8RgEF0zUR99eueVA2OyhlpQcc0vlp4Hpu8hblpM8hEed57KebomA6a9
	thdOY+FKgUcQd2NsQ6l80WZ/byXTxBX8Vl7ZmYv4M5zYXBPGOIsrB53nhWmwX57EUXPPjnQuwu7
	CFKPWic3IIOLTc7TFBhns6MCGGTVCRVZakOWD7nU+D57QLt1YKMVmS6P6VzADYpxaFtFWJR3YgS
	a6PpJ3JJ150QQtlyL2i9/Pwpaax+6m95BsaED7qjHQx+G2w=
X-Received: by 2002:a05:7301:f10:b0:386:3817:354e with SMTP id 5a478bee46e88-386381738e6mr28013746eec.9.1796014639629;
        Sun, 29 Nov 2026 20:57:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm19992727eec.12.2026.11.29.20.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:57:19 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: psxpad-spi - use devm_pm_runtime_enable()
Date: Mon, 30 Nov 2026 11:57:14 +0700
Message-Id: <20261130045714.654571-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

psxpad_spi_probe() calls pm_runtime_enable(), but the driver has no
remove callback and nothing disables runtime PM on unbind. A later
probe of the same device then calls pm_runtime_enable() with the
disable depth already zero and warns about an unbalanced enable.

Use devm_pm_runtime_enable() so runtime PM is disabled on unbind.

Fixes: 8be193c7b1f4 ("Input: add support for PlayStation 1/2 joypads connected via SPI")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/input/joystick/psxpad-spi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/psxpad-spi.c b/drivers/input/joystick/psxpad-spi.c
index a2b00e420e38..3f3c2e27f099 100644
--- a/drivers/input/joystick/psxpad-spi.c
+++ b/drivers/input/joystick/psxpad-spi.c
@@ -374,7 +374,9 @@ static int psxpad_spi_probe(struct spi_device *spi)
 	}
 
 	spi_set_drvdata(spi, pad);
-	pm_runtime_enable(&spi->dev);
+	err = devm_pm_runtime_enable(&spi->dev);
+	if (err)
+		return err;
 
 	return 0;
 }
-- 
2.25.1

