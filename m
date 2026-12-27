Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346794;
	b=AbazBumecEuCOzDKQnOOtzduk2VBhN7hWy6IRES8Uq7ERdDitKvXySLKFtxyIR9sjUq/
	 hSGXAF3nPX4afh9lps1AIRngRUij4DolfNeWPNRbfRybaYrzcoPGL+tE/IRlEMqQ7dF3T
	 1YTSbMHVGfow62Ah6sfpA5TPFjjmhSHmEZka23+AafFaLYYD7oJBQEDKlDLsapWN/hv7E
	 D8pyoks0PhsnNEdvI7EVN+r2PIt9Bi3mC9oQZipaKsvZ++56I7QUeFnSKxpslbP9LF8m+
	 byD/LorZsIMaaT4EtzTNfY0XIEP6H5nG5ZwUfjzzyVy9/4dVLxYHWgMEcFTef6bdUHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
	b=KnAjYBrVBi5X6zWSk7mpEiwG5Y1w+MHxiVtoUD0ZjbgYv9EgSMRONytwweF5fWTQvD5F
	 N6W8O8CAP/AWH4ImO7ahuSBwsaR141KyBby+wj4/6/KWPKA7Anl+x2j/MoyVZETJPRJ8Q
	 DsYY4i5G1hhzDrQN4Bjm6Q9ZKOkngdJJIuk7OF7+xPQVcznFBd6e0i1Y0ZuG9+AJNqpok
	 caThB2rSePC56mcjpcQvyyLPGlMUWE4hF3LK/v0kRz1zUbEhM0D0pk5/FdvoaDizYRHZx
	 bPMy2LLRTtLbh/DJjrx3oZK6Fy8c32z+vku4KUmpZaNyda/KRgGtR+eWodaZMv1cBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BA8606A6B4
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 04:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BA8606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2367261f8f.3
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 20:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346793; x=1798951593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=hdPdJOr0ah/vTyNFUHSxPpC/kfNVVsWXeuumpcJJAF7CdqWr5adMqSW+gjjMBjzrXl
         3moJB+pW4s4gel4lxwG76nlOJUuNMLb4ZF1vYBrVD4enSGOYtWddGgpuqI64bFAcn/C2
         ++v4liPfa3a8/j/2T94pBvWb/NNimRBD5LTMGX2FQgOt4SKLy+evMtlxeFXq+AriuVbr
         pvmGo0EinMdwzPaXYisjuwPpYxa7u0tVMInl7K19B7oyJAoScS3MZao9qvEKs4RMtA97
         duSrsx/EVX+mc4iftTit2Sqdt8N/mnTIgWD96sGZ4wcZKQ0CwibnVo6uJqHT15DwyTGU
         HaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346793; x=1798951593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=ilSQpgaEsmrSyEQxdSu2XdbaZP8m2sYH4MOnRj542ThFOaE9qxSSqPz7lJ4WjMzwPF
         R1YxwUIq2hWnyeEQ9s7FembE2NxNo+OHsInUtBcUnmETWR5GYMV1cW11txnxCqUuj5tC
         LvCJ7IWmJ7nL9lazu/a0Ac5nEbeTUc8H1CJ7GC0+7qCtJXDWrUwfpsBTpblZjLcw01br
         ZTn7WKcncY8gn299dPAR0ETVWOKGgG6H1QkhuOt7cXAaS5hWlfRJqyC8ZXrybs5Zw00w
         ZfNSozTgsGfueIphUgKfcoQHVcgdg8hmKOIQtUn0IwWhKd0H8WnvzbteVwDVmi2RjqTA
         Fq9g==
X-Forwarded-Encrypted: i=1; AL+hErFazhberx7QTyaJEd0zp/Wh5c46pOVXiPATysvYeidUJekWOzg2naB3q9PEkYUjmQaWvWfJe97f0cEcXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfBD01x91OL1n0/Nablun3ccMdBW//y+Mu5lVb1WI+IrAfWhca
	f9x0h1od/1kFah6/6FeZ3EKEUxC/tXsxYCuWH8D1WqpBnyr3M7JKNQ3x
X-Gm-Gg: AZFdTZd6qybGOdkqlceS24WFREW8gdwZHYtRj5gMPJIPNVYYkgGH2rrxzsGuaT0Xe3B
	gdAT+n1oZgsPq/YmZQ+6TVbMpALwndHm9rNSamIisURlMebhPuy9LEVfdj2tZFOIk4xQMsxJBxQ
	i9LjAyHU1hL9u2jZYv+FhxCHAnjmqf0RHdqZWT6ZNdKgAVZXt3z1TdGtl+BTda91hB17W0cE40w
	rx8vm2SF0bRCVwGq9dnBqW0oeuVKx7q8JevbVAvxJ9WHrKz0+BsdY5QP0IUYwT9KTC7XvfZQkst
	SjnjaqyaRjwb1e3O6pKWc8a0HUXSHuSwImmvlQkw7TCw/g4rStcsnquqYtPKJlOGwwGosHxKXgA
	J6okCrMseKWRcGTFsUr3X3cpCWDoarkB9x6G6R54nlmhNUBBCz7FZoTEnWwyKpc83zJHV/UMVpR
	Mujj+9AxayNMV+XMYyP4bTTcTTlsPvV3f0z96VhjY7AVGYAbu2tjesgLhg1P3UgD4Rz28ZhmMoG
	/ZeBkSEYdwvuvNUH+/gEBl1LvFYQvdVXpUhknMfdLXN/ONQVQnRMSd3nkLSKuy18tmG8OZgrQEP
	DdAKa6eMoz++6yexDVGSXJxVnu+c+vaE8MjhyKIVKPMFIm5PGzOMISdeajUSN1jVoxqdZo3Wmo+
	tnghxk1slu5j35Sfhdm11DQoEzvFrxCtrPzSV3So6QmI5Mu7gYxcM8XYvfPHJ1bAfhA==
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id ffacd0b85a97d-4effe7bd73cmr24925927f8f.28.1798346792698;
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 05:46:22 +0100
Message-Id: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Move usb-role-switch to the SM8250 SoC devicetree, matching newer
Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
boards using the default OTG dr_mode with a Type-C connector do not
need to duplicate it.

All existing SM8250 boards either override dr_mode to a fixed role
("host" or "peripheral") or already specify usb-role-switch, and
dwc3 only uses usb-role-switch when dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

