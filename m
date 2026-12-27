Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355756;
	b=dqn5Rbkdvsh94xAln6Y1R/hq8iCpsGtNXfOZ/9LMYWvsE+pZjRqWV/QEgLxIUC7C6g0L
	 apnNRwVGx3WLBwwXrHvLfGH85RL2TOy5Pn8NcxHxLpP1mBIdXOezv2YhVwTl5AVr98d1B
	 6KemYsv5BS+TDgD7S4C5iqhK8F5otn6iqOKY4qmG49Ng4L8hhOEFXRn+NfmoQ1E0JTRIZ
	 zxmSyaU4klAN48SZL71O0SS5Ri0oFN1dKkNIT6Ud7sM0i13oONAxh1gkuKhTr8xkfzWYl
	 Kb6dJtuukPczGjmrr7OZi92Kawxx50v4U6lNgJt6Y9d2j/Rb2QpWqj1COj/4ooK7E5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
	b=xXC6sVs0+P/1yYOdeblM+fIjclj39Ws6X5Rq79lbpoeuaadbk+NZSrUhT7i3ZqDAwJ5X
	 YGg/CF4xb46fMJDm74RY+ixMFsQHSaD4t5JhU2p/zLcBQtJszOxbHYKarE7w6jnD8wvsc
	 AkmzO3zdkYSWX63Qm+nCUixEiizEW9WA/eCV87z+Bw9GCA4AhvpOFUNvatARyR5nW+btF
	 Cx1l6aMsRpwqzTP+/5Oq8Too9B/JPIFvNBGWJjusuLUr7syep5Z5c3gG+oy86xcq23TKT
	 NJyrkPg3bfyJrx7iA7KCu6eSTtHLWszdWDbSUb8+3utW6MdLhUfOiRFZmC4ZeOZVJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/tyx+Ez";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2EE606A6BC
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 07:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2EE606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/tyx+Ez
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso37659235e9.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355754; x=1798960554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=A/tyx+EzsiCItI+mnMMuoTw/68KYuutt9EwZvoeZdh2qnUc8JmNIX+D2NCZAVAL7LR
         jOHk105fjA93G68X651rfMkmAt+mK2AyCWoXfUxc4jz/Pzmi7Dm+Jp8nULfRA7uwK1dZ
         mCGqQ+2f62Zf2PEyHqlzJbO9w0AwopXYEffM+XfDrvbDdKBmHqjegCqUp7cNecBpWUup
         ZUfYLNJAV8HbyINUfup/1+cwXgzrN5n6zjZkNlKen7m2NjlrJ6t4o18XtyC+w0O8l1Jl
         Dj52D6x+cWqCVzzhPid46rqZLha4Dl5HQrWZ19rw/1mjmS3FqQejKvlhuS7ikcoYv4l9
         85eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355754; x=1798960554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=eB8dCAQ5BBcuoLpQ1P3Hou/pGLC1KKxctMr680SZdeDUttkDL7vvF6ZzfovMl2nFNy
         liz7qikIMut3x/xqGBIHv3BgM5hYW0S3VfqIkMCfq1zoD1ZhVqJGKjbZdYRe1YY4ZFk3
         Ozsmvt9LJYUylHC41QJwZ+5Szjh2Wv+AMtPiLWBJTcMUtLlGSEe64s/q90JVoVbacjPW
         A0XhzB3czGOmOakO+koA4oJCeXt9aFwWFY02Yzagsn3k8F25yfrtWs1It+nrz+FM5sCJ
         HibaLIOwcmHZoq3NdL4PZdutaUG7hBivhR5K+InPDTbaKKkpZ6tO0dflMO+rjKUlOQzN
         H4Mw==
X-Forwarded-Encrypted: i=1; AL+hErFkD6ukzJjEvdS8FMXZUWPjHTGVjG05YNDWezpEreNIr2mIkCv5WYbTbgTxzJMQPmcEu47o6cK41YLnCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7N6JWQez6VeEghnkMTTKERA9jv46ms9t4N0n6EjCkrEIwGHf5
	UTNLojoF8jZcE+77TFLsSyB4XyGY4ptf8wluF0vFDJYw895WWgrKe1yA
X-Gm-Gg: AZFdTZfJtwjwChYQi2yfoZKEdMU0FWJ+ej8bYhVE+lW3+Nez6T5pWL0ZS5Ytq6SxGsX
	Pel+ENfzzhB4Ffoq7s10BREdaqk1crMgFNpU94BPa+8Gg+g60xAQ0gEHwPh9Uf2nOQQf7/1S9/O
	XXMg7CEMuNzWM2iCHci0Xyj0iJnsBUJifa40kApQ3tGoyPH7bs/kfXvr0J1xiel96I8V8+sqnqQ
	HfeWWQQMwDnGWxqFU0ZdSlDq5Kum6Q0y/NJH8vuZ8tyaXThiXWr4glkSYP3JR9hYRxJwh8ifnOr
	m+DoYiSYct9hOvbEgl4O3QZglXauC/wSegxSgcb9LXQjmt8bwrd4cY2ihjWu4M9l+kOMRrtDhqn
	KRv6y0qwjbDFD7kkr9cUXfosEPnXuUyGZJqAV9e3jTbyXTfJe/j99bOtICixok5rVaereO32Cen
	xaYDH0Mpi6YGDN+nO8fzQVybYMyErmuNheO4gVoI8bFR5cWnrQXHbOwMfTJArnsTdUZ1g5JdWMC
	7ywyNMZacEl55wWR62hzGmsETYqYAjqz7RkcMEK8HeTKJTPDAskpig3lxLYYDaUGRaW7cXDiDOt
	/NFUcBJMJPdzt1E8/KTHF8acfkQPt9mmTFYM0a346DBb7EuNE5wq36wJtufnaXxW0VVMbs54Y+K
	helMg3c5O2Hqb71Khu9hDMaJHaZG6OOziLlELGoxp16KW
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr245048395e9.17.1798355754266;
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 08:15:43 +0100
Message-Id: <20261227071544.11513-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Move usb-role-switch from board files (sm8250-xiaomi-elish-common.dtsi)
to the SM8250 SoC devicetree, matching newer Qualcomm SoC dtsi files
such as sm8450.dtsi and sm8550.dtsi so boards using the default OTG
dr_mode with a Type-C connector do not need to duplicate it.

All other existing SM8250 boards override dr_mode to a fixed role
("host" or "peripheral"), and dwc3 only uses usb-role-switch when
dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi | 1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi                     | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..98326f5a1dd6c 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -990,7 +990,6 @@ &usb_1_dwc3 {
 	/* Remove USB3 phy */
 	phys = <&usb_1_hsphy>;
 	phy-names = "usb2-phy";
-	usb-role-switch;
 };
 
 &usb_1_hsphy {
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

