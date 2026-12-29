Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549330;
	b=CO2aoJCBizFs7WtH24uc2/aU7PV02uLjQWUGEQKAoc/lmC5rnQEVVpeq75KncnJCt0r9
	 6M4ckgP3FJQxKl9pPr7dJMVEdx2cRGtC8wYf2f5nDciTSyyNvLQZUt6YzDzrb8W8mFtQ8
	 ENUAs0rvqR0RIHQXgBLsa40CQQMsP+4nvl9UMvmTSJ9dgQrK/eHKAX8S80AKJs1itv0Sq
	 xU/ZTNXhDzpR4CJf3XGAH1g7aDN+TnO8PAuXn5phVi3nMpnX3Zi6fONhNNmjAabayXGt/
	 LcL+jkTUfgcNtmQGd8G1e8DdqK8Wkv/Y+XqnOJAEd5GRZ87due4HC2zrtCrbh8szGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rsjC7WYu/RHl76naeO8/E7hfs08vI9PcUL69O9gfvnM=;
	b=DI2w/Y0QarvvkCoh3h0g8uG9hq+FR6gbGsfCK6piHX84YYaEAuHCkHr5CSnlAj7LBTAd
	 L1bzd8OKiArZG10CUU9B3TYnAN2jBKvH54mCs0+VV7RiYIe/q6a5lP3gO9rGbg3HwHcsf
	 3W0UaF4jXhfUr0aU9adp2OARzVo5HWuTQiJaXmz6i5zS/S5GybK1I8Df/kuA/QKkbRAZh
	 ZHQCH45+DoCQUT7UQlMBBVvyJTW9o5JzSTs9VOgbTG4uiOAcyxUgyUOB5UIxltZZw+F6m
	 gSJzz7RIYxa01Fj0MksOvuKzNlOTEfbcvru9oSWtcfGfP/crZZkY9sLZaQbh/VcZDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6lJ+m2F;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5822A606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 13:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5822A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6lJ+m2F
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso60511815e9.1
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 05:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549328; x=1799154128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rsjC7WYu/RHl76naeO8/E7hfs08vI9PcUL69O9gfvnM=;
        b=n6lJ+m2FogAmKceTPfuMhfQ9jz61gyy4GJTdoTm0hEM7Jm2zRdrlE00owoTngUqioC
         Kdv92eFFH30GosyCT9qAjlsCYumugg5xYv3+JEU0Hr6At7XkvMlDHO7DECrCYo1ZMVIx
         c7V75WtzfG1CKyJbST2BXPeki8MhJAgmMuB+K4tj759z3foLRO6Hzx5EEvOKd6JYhlKA
         CO8wq1hEZXVyyXeX11EzStpAq580tYUKC0l+HCRDhu6coovbqJBSGsItShVqu8S7lZxG
         ETKA6ugGBHDgf+XQdfVQjBzTSkX0sBC7zK45cuB/h3DSCdcdJ65yAokcEUlELyk6baA1
         Y0yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549328; x=1799154128;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsjC7WYu/RHl76naeO8/E7hfs08vI9PcUL69O9gfvnM=;
        b=wPwUmRiVW1eIEtCRTuskYsvNfW2PcTJ7XghTho5vPjs1ISovouZQKueo3iqJX0ffUZ
         0hD4KAshhJKyQhArJvJOO0XlCzOhanxkviVwMhVpqvPKZ5A9zEd+4UfyOTO2gtQ4xzS2
         hxuAMax+e5FsVExhFk85ylw2JshE8XO7+kLYV4dlHcEOXulYMcAF8wYwUqNMZoF1IplD
         NRDStkC7PatrXR8BlqcgSipLy1ehGLZGTuWTphnYZuX1hrj5sUr9/gzNzpkuY5irEyDd
         lNny3+gCbCZ0jFyDVAZjg6zYHY4aERw5mkLdUd2k4tKaU/Whwz4snTlQAl20i9rOWznv
         LRAA==
X-Forwarded-Encrypted: i=1; AL+hErGQMzw980XTB6WSD6/a6v2u5IQnubjuvuoYfIU1oVT3UwiNned9sfKOplTQBfhEEXnX8SKsp9euEGAXYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uER9BizOmfw+7hQKK5iwV8uFv3Us9meY29iUv3e8yu3bonN62bM
	l3App29qkwqHfqtX6BN3vpbONYBhDCtZXqQJePg3kFYRHQ/T4oLLkAsk
X-Gm-Gg: AZFdTZel6F7aCxIY9jXxVP3KUCTGz7lSPVn1X1CIkJg2nJBQB0wob4vKD+1jN0+zfKr
	wn/5aY2vi4dX9K2FpDmv7pKnyL9hzniqZfwflORkKV6+iP/YaXkdCjzwQrksDfhwbB/Pz0EdZkt
	qhT4UMgqb8JVmfRfYbeRIuP4nQcGTMsyr5oJoo2RLCs5/+dKe9Ee/BVMjnL1Rq4uA5/mQF4bX5l
	Hp1uXsu8FY8wlakPSpt76kntp7fj9ihKNWiXPZ3Bpadji8fuTxLfLj8bEvVl7DQpXogvQdUVAs7
	lVeL+HUPQwxEDMvTQladTLE3RUTZ42GINo2ehUbgzmRpLwm9xfXju20LDyO4eTXaDHboJHpK0pM
	Iblvj7tgklfiCJPzt+Nf5JyWBy+OcJ/f9Em8QzKdE5/2HNYbVsyCOOc1vpTFiE8gvBpyZ/z9DQS
	s+AU1/0Sc261Z0R2AbL20cNRwl5l2lC7VHhvbQRriTGC8e/B8kVI9EIE7/ARaSvLoEQMGyVbD/3
	8y2qI17cz/zh3h+86bj2PBi12syhItcezrWVECqwVN7rJarENCZlrhC67XXSlW9MCKQBn5skaNI
	iAOPvLjYo4Y25RoVyaIhbnyYU93EqHEzlD67Yslfmm5shQNIzCOAVIftug45oz5AMPfyONiXcT+
	ns71d1xJrTtZgptG0to1jbiTgEhHDjBGn+ReYpDACqX71npj+vpBgnm72T7VdQg==
X-Received: by 2002:a05:600c:6387:b0:4bf:379e:e8a1 with SMTP id 5b1f17b1804b1-4bf379eeaebmr76649705e9.18.1798549328498;
        Tue, 29 Dec 2026 05:02:08 -0800 (PST)
Received: from meven-thinkpad.home (2a01cb088745e00090de407b41070a01.ipv6.abo.wanadoo.fr. [2a01:cb08:8745:e000:90de:407b:4107:a01])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm710659475e9.8.2026.12.29.05.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:02:08 -0800 (PST)
From: "=?UTF-8?q?M=C3=A9ven=20Car?=" <meven29@gmail.com>
X-Google-Original-From: =?UTF-8?q?M=C3=A9ven=20Car?= <meven@kde.org>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: lains@riseup.net,
	michael@neys.be,
	contact@nomoworx.com,
	linux-input@vger.kernel.org
Subject: Re: [PATCH 1/2] HID: logitech-headset: handle the error reply of the receiver
Date: Tue, 29 Dec 2026 14:02:02 +0100
Message-ID: <20261229130202.1683387-1-meven@kde.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <MESSAGE-ID>
References: <MESSAGE-ID>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jiri, Benjamin,

I forgot to mention the target: this patch fixes a driver that is new in
7.5, so it would be good to have it in 7.5. Without it, the driver sends
a request every second for as long as the headset is off.

Patch 2 can wait for 7.6 if you prefer.

Thanks,
Méven
