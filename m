Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308852;
	b=EqPNEwLJ47mlrc5NiQklpqa++ap2m+eHvzrqNxlHxiaKgFxL6M20CxskgMJQg60gQn67
	 TqHboAFSPrTyGsUJC+Gl4EibaFujueyt/rGpZ7o3W2dCVblYnQgZw4bJplwRgzmf2P9Ph
	 diEjSZe6/hZ5w/zKc/Vf/cGymuHa9UGBkG6AlDg9o0OOqQUYivfRhgu1CLvqDY7ORuLKG
	 gfphQDixNFrIC8b9k4/wQQnFHLNTQNBXvi+XFCN5xTFG2yVXATLQ7xJUs1P1NyRT10jMj
	 Fx7C3wn2f8WPnvHfDufr70SLQFdBOSvwRwUUJ+Zoyxh+PYTyn0tbVXZZTuLtzBpyBjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=CdttCkvf3WRtlKDkHB0L6nD5dsTrmhwBwEYVeG9mJk//U8gqWhH3IF20g1Iy84GjPosx
	 4Zah50MaMqc93ec8y2buPxyL98F+8AWo+nEEA8ze16cea5TjCFdkT+uoud7amALEwl//U
	 TyYl+lref7UGhYg7wsME7uXargE5arDnzXrhS3Ln5fEYOCSmdfQYUd0ZllpDXRNA9BXmE
	 zzif/2E/iYLEiKP8+vW4hKZKCTCjHCPtCJeH6jDNXTu+b1uaJRPN4MgLskZlXe1iA/AgY
	 vsZQUUWKcrzr7Uh8goVefEiueW7r4yoQz1nu3wvrlGJ8GRQjYr/NFrRm7lLXvmDoD+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419D7606A32F
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 04:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so158915f8f.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 20:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=x7sjG1os4irsdkpgRyxZcuGxKX1bCeYEUpExlrUFB+TEp/UQra97/eb47KngVQzWX9
         EcHAhglQv3A5hLsR3vZK/6x5pHIYRHVw5kvZzanT2HY9lCxAY9JDEqyabPN9qNaIgwvN
         vNJhTP+R11IcwJuK3FuHeVT3bYKGmV03+8OX3pIDFFJokiri/SBftnVgDXUzDpW2xMLC
         TT+aTjEUpvBV11QyJeAsA91IWVos8enEtqvnAmWjvC5urkQQkQekQji482tY7cXWx5Jb
         nFVpARI6sxmXMnuelhXoiQAWwE4/l2I/WsxXBkscr/2KpeQGUzX2jRJOBruuY5svwIwU
         3mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=Ydf/8UzcYisE3MfbtH+axMT/NKzGUjMk8OIy+brGijpt+V3R8ygJbV6M9fYHAG73Qy
         orATmKMRYOpQyNHjXRbdTo4nIBN6Lqm1XPwf/ek+lra7eLZjjGsSf0pSqzAgWE+d8QZ4
         bw9fxXNKJkO8RHyJ4iVczBdOvHfM2Bv7h81qwHx6vm22n6/vlmvYNANOyhb8yXRr1ZxN
         4c55CrDzOLat0uER6r4Rjh9+HSKgVf+Z84sesuvA+4C6oamffVncxXiZ6dR/Cz8cyvV5
         nmoXV6mWfpQCPBOpj08tKynhQEZYBfw1Hit0wTCXATGWqv9787LTn5N51Plpcpgdx15Q
         tNZQ==
X-Forwarded-Encrypted: i=1; AL+hErFAbx6hUJL3SBtuR9IClS4KUjM8WpkZZmem+8v2bmTwIQgZrEmqtKzR03fJMJtcMamVUSi84FPyeJWuDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHo0JVCjElESMWtZ3u4ljbMRNaI3Q8V5RnaLz4TkkSyMA38v1Vt
	RC/atkkQWPyK/gxL23/o+FVvVdjUkq6Cm8/U0PegzicivbqBAkid5Y4U
X-Gm-Gg: AZFdTZdYlYzZIJxwlGQWW1iMSBsBw73HNxsc6I5bKOeYJdSNnQkLtWD/0GmMiA/ClQx
	bUakmNFWeWtSLdBGo9zqJCoe36KmjJkgLx4y3gsrkP4pP1x5nsIyjtG8tY0Pj2wRmG7nLaK9YW0
	JtWYHu1rc9faNrnheH87x6BupPtAlwmS5V7c1VRN3rJvo/JaEETA/pbr8NUgMAeHzFH8T1Kvia6
	RfmIiZFYaUI2smacBnBWIrBpzLaiHUn4E4PUC9GUGZs8h/ipHcFOUx0iOuhqpC7IZb3SON+iXrk
	CdZcgyEPf3YXYJJoGsUJiojpc8BiioAvOlHzA/eZc1XA2BqiQ1XZtV2aoYfYb9/GbZMTNTJEK/Z
	1oS0zv7KG33gHMXuv3ns/z9J9fnf+gfwAVM7kUhz32lDjTEhJl0VMH34wUOz6LjJ/WONWG2Cuqc
	XsqcqB3jWfF87prvjIfsQtdvENstB/IX33BAFkL6WU8Sl1MhJCmEauKzzKJ/w0zIWZQPaYYliJB
	xa5tCDiFgcuEk9iEB9inipMP2uDMCoNfs7bVZBnexHJvpkwLPdvrJ6uku7XLis5Yn4IE+B3AMdD
	1Ur2hxIwsR3Fsdqvn/r4VhJu441ltjEGEbmEBD6MUH/d2kxgFEcjrggE1oVlCWYD55ygAFVJdka
	Tc0uNlBEowfLtOqRXXToHahg=
X-Received: by 2002:a05:6000:1a8b:b0:4e4:a3dd:f5df with SMTP id ffacd0b85a97d-4e555145bccmr13504845f8f.6.1797308850501;
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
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
Subject: [PATCH v8 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Tue, 15 Dec 2026 05:27:21 +0100
Message-Id: <20261215042726.73674-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

