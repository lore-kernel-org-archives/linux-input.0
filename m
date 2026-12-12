Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046692;
	b=lL6uZC30ppDRlR6BwhwCsInGzEWocnSQfgk9+otKIEegzSHFFvzwUAuSDcBVdJn3t4Fn
	 TRvssSNtSy2QmiJZ0MPtjSkdr5v0aQ3UNE37kw+fJwzt40bn4WQ6Yikl0WE5IIbi7BnVr
	 au977sd9chiAlpYONG+sMrlYO9ooIj/PK2Y2kYBqLc1iNZylBA5YhY70E4TjOg/3lmzb5
	 /AbKxXSSi0VjZnc0B48VGwTrA0dp21mcCsOkdddIAfsMNGVmpTiegtPdMIPQWKJvmYEWc
	 3aRT1Xv74ztqEN2jZQg+RN1O/08Kv0VemFNGX8xcKhlpkaQfzrxuCN/qS0CuZ/IMp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=dNA5YQRHo9KsOixAWLJX/8sTaSI27KGWmTaE7X1WpPN1DTOiJPNhRpwM/egn+iCRi8+0
	 IirJssvh3T24Yp3u3n1/0IlimcXH2g/B5u3neUqnnuBWv5Cs7yCc0NlJ8MaLJSS6/ltQ/
	 7Mm4MJh3W9uySaF9PfnBddgEtq4QJ4Mx3MbpA2IoAR5gcO4X9tR18oHK9F2GdLtWsSEgK
	 TObO150obL1HE/0s3h+DeFuyyzt7L4EvM+bdy/sOktE+z8CFptjEd2i4RkdbIxIun5JHf
	 jZO6+s/RoghWqjoPDAxXiaMSaFMbmIm4rRjC/946N4GDt/m2m5Jd2eO29Io54Nnzc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcApE087;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6E1606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6E1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcApE087
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so192555e9.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 19:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046691; x=1797651491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=PcApE087CZ6bTRJuoHHCjRT/iKMuVq8MPmI5ejHEiQEAw3c5rbYS5TaiMECJ42n4dA
         oo8A1jwRn0WbG4XssLwLp7Ws9PUCZgqjMaVU1qhwCobHE1xIndh1AWPTAUxZutQZJEuP
         bIcPIwQrcKoLImhuR5UBqZzdNlCgETUAfFRZZJxxYixlnYDBUrw3GNUgkxvU6o3rgzwj
         Uj78Z8P580BJDbdJYG2P2SQpGqwc4dHYzh2CBLNv3EFZJ/jPrK9Seag9tsV+6PcVk2Pa
         5kYMjgcWms2NP9A57i1O4myuxyS/y1VQ8l97dIX/l8bf56xoZkbrJi3B+MY6Vdx/1YvT
         vb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046691; x=1797651491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=HqwRzivv8gMgKLYKZBZmG1I8kzb15a6ipAzd1tLxTXZaAK4jBEvPTbVrYgoXqDAuFx
         2MFdPLfcRPKvHilm8Y2hQ6utcMW1cdrrloQDRm4XtHOCM+HqQkiarMhhr/5JW+NmfkPN
         nroFDG/SorLOprJOzTsoXuupBaAQtBXp7xwj1adSGoXG4ArQ5OPCZgJSEwwmXCKUERBw
         bk0JTPzqcV1h0r74OwNXEjU+PnMy9PNuWzeCITkevuA4FVHBOW3DPAAy4CQn76PbJM4m
         4bdi+RcGjzs0DdrzAXMabV4lliFcI/BTsRS83l9QteWajscNKr/JD8Wr/znvjJ3wy6gw
         rTVA==
X-Forwarded-Encrypted: i=1; AL+hErED/f5MeXDd/rBImqRMZJ9IFTvMmVLT9KMNu1Ul7roVEdAvSBMp7p6nqvnh/nAuN5qGXLdZTHajvNLhCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dpbWVluDrGs5RLBIYpyJ3Qmnd1yMn6pW1E2cvCFb40aPqfJI3
	8ACctVTgQgYCAGwWYO0xy6AfEcLgLrlUbYMlWtSN7TYVcpwxhm1vPKG/
X-Gm-Gg: AZFdTZeVl5WpSrMXd+MZUfHKdyBzgyJC1snmmn1gwEH1QXVxh1qhFEWyf0JRTLDS5lO
	SOADqmwki7wS/gcQOtBZUDTg9wmIR2m4kf8d9fbWYR9gmOsZOOGqyZmmpwjWH0MYgWx38gSYAHw
	gU3f4nIDYsh5I0oxituxcn3gLmXoev7EN3qBcLQ29Rg70JB2k/XhNTqPxtFviy54pxfG8gfHZ2a
	ffez8VpayPaWleoS8gIWdi4m0Pl/EpVCVXCLaDtojDWWJUvmTzCONCPJSmh50/VhfWxo00phJRk
	ytQ1S19n89YwXLH3F8Vqv4jkzVuNWchZ3sc6SNpkSHV5ZvybKHRtu9j+f0UWq2A7Lqma7BBffvz
	onCr5PoQOznKD6ToFK1BWOtnh8WMvXt8q4HjJ2IVvL+ZWSwu5jOpSYPiaYijuF8C/W4DK8eLB1T
	vkjuyPERoyDJeUZhd7hAnB0paOM5LbxevmDJlS4e3OW9NbT6Fo85V77/zDFuH8s0AXpVqqbYRin
	mwB/d/aF2DBlJA9OS/9dWALqVnjNyjHz1Vf8hrMQVOI1eHYoSabu1CgOw1CBwTfo4iRbhCjjzLY
	PaOPqkU4c23s8o+pxXm/aye3g6R20ZLwooFnJsTpBjmuGjCcZNv8/wFVebWcFwYTBtrqcmeLAsg
	5gJH3+4gCdaNqmNQts4/b/rOwgw==
X-Received: by 2002:a05:600c:6705:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc34d2d086mr5919435e9.14.1797046690891;
        Fri, 11 Dec 2026 19:38:10 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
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
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sat, 12 Dec 2026 04:38:02 +0100
Message-Id: <20261212033807.32422-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

