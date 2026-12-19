Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696378;
	b=SEU+f1/GA8ThuKVkUceR9bhDYaM06NvFr9YCAHTcOOnkI10OIPpg8f9oLw/fp9qKX2fw
	 J7c8CaR0tvSXcaxsIvoYQYe88FEj0SoBLgCL4+Yg6h944XsLWcECorsL0BBc6YlEbb8Uw
	 0FtXu/w9zINANQBgEOdDFCvLZus/Du/vUcl1DFr7zkDkFtCb6kCagBpsIPJLpzke8a3Pp
	 xzdgLtKXpO5TzlZ55XPq1ow+P3k1gtEN6lnId3LAMGjABKbDPwMDSKFWXmTqCiY1GBRYB
	 w5FkUEzvc12BHtScbkk1C29TKw5o7ss3EJwxQTX89+PiY8OH0VMgLspy+/LYBa/hWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
	b=b626SBblGGMtngMwsuIe0ov1n3j/87UNDZHWJeAZKQFKrmKZmhZwj/P1b/BHoQ9Vkv4c
	 OlEV+aZoc/sNb3FU2UJEeScR2DtNxip0bNtK+oEcBShCEoQ0nI9Bu8P07/1bfYKZ2INTq
	 /jFhO7WFfo2G6TQJTQqYTsx7u79MUMEazYGIInWuDVKDsN4Cq55lFPnUEIvafutMp0lx8
	 5FZzOpD8wbmMj6xb9sHC/n8DuL0Igd75D3cYuKE25RjgPlDUvFxZAOD9LgthUpMN/i4Qm
	 ibzYfo8oEw2/XocDEiJwcnLhPVO3kQcY+r2I1kfM5+NMBXolIlyS5Zu7L7nE3WCrZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPPNnItv;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251DE606A680
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251DE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPPNnItv
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso4421034eec.1
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 08:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696377; x=1798301177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=vPPNnItvRoxp8l2ICYTvCms6jt6YOKpbUmleyCfyVK5YZ5OAf4sLAxrZBgMXHtVCtN
         5eD0MukHBCGUslD5uFiEuzvZU5+QVjg8jQcFExBoN+QGX/VSQmCSHN0S239+xeQaMzrX
         6mcD5fETp9DIGpkLbsFc6s8y1QpsNE2zINr1LSg2iGt4XhCE2DRrk1Rj4BnGxBeFyyFS
         gopjBc7tXwT7ew6J+zHgd4EtR7tesnWV1/i2iMjgdVtiIKRlwJkTe+CnFEfi7PZqwu3R
         uPha4/y/owIlN4+2IqFuuxRIRUE6Kp/v32AZei3U1oK7orMAwM+7J8WSl2gKnfvGqdhY
         QPkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696377; x=1798301177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=Pd/5MW9NywUFYbPK66yaZOKc+KrDLmlUCZdLMkV8FXBavhE5KYrakaCBdiQ+AkqAH0
         NiMBCZ1NAMp228GpIwKm4iDs57b2Dgb6nprPQ9MFLjOq4o84pdENiAy4sZqSzWu6gKRZ
         sFRvRl0qtyTZktUqRnUOsD08+lEHC3NuXWJeZq5GVMHtfYQXO41FCsT2DkyMo2NRAoDo
         hOmn8oAhWgOuv5KLXEH6npH9IFm9UiFnxLF6THqrgXMW0BxqCA526VJS+ETZvIGx3e9l
         JQX4zWwCvwGRjcgzdm72HztB2lwMM4UuiWLq6suNoMfy6jl1LDMNNDuUnFHfuF6M1zuI
         vgnw==
X-Forwarded-Encrypted: i=1; AL+hErEo9J/QbjOntubxSYjltWlhc3wa7jjnpWoyrEKL3d+XFe9L8Sj3r08dQnAEpio2o5khC3anEr+axoSzBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDLyJ0RHekgkK8XJGFLb2c0FYESdCvBQU00cl9QjdKfSIzRnhA
	+VvWKf/f0evBa7wsyrI2IHNX+t31JkEvrP1Od0fLrGmLM1iX4GJKKZ36
X-Gm-Gg: AZFdTZdkS/BdukTfl1qnmX2Hb6nfDyY8NP23ysahdbKw7Z7P37lncCWOTSxAkNMIiB9
	8PiGhC9GSMZxi1JUislgtkUqjdpI0qCpYmdMyre8zDbdbXh47kqV8lQHqst8JJiGJD1cIPT9U90
	fqtiZnCVCetkex4kZYDpvm5Bs9drDLp+ZyuBNO9wCdpQwcYISCtgHOHX8AZys9EUOpOomMbqvJB
	HHKywBfQJT8pmvv1oGA3+uIx1NUiEl/ZMx5IX0i3HnSq/FpqTtGIWgBYCNUthSeyREl8vv74yM0
	aJ1hYlmKPsvyHwmO3KBPDg1rk1JEO+/18gbcGaz1/F89NUuSXaUKbUtpIXMKmw9rxvjB3c3tgUR
	zQdmZdom7f19Jei2x8kY4mN2OU1C6ohP0JCevZoyAd/P/BpavPejYJ4T5u24m3YPW4VQ7TxUzMT
	B8MKcZe2yr83AIjxPyt/BjwQKXcXdKfoVIT4dCZU9W7QL3QkiA11G3iv6sv+GXfEPmbBL8kwDfe
	AMoHiA+LX9l60zqWaMia/0flAoVaZLiW02HcEXsqM19Bxqqf391cX/05WY56dXOOkINdzlR/SoL
	QKQ+Lku0DMH0QpQQ/UdfXGtCOZML2Us/efUXQVI+sOlYdbMQvWU36/PrjwpB+xh/DcN/i1BQO55
	9KyQMf8mjoZDSmx+kFmA4
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1747139eec.28.1797696377073;
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: rk8xx-spi: add system sleep PM ops
Date: Sat, 19 Dec 2026 16:05:47 +0000
Message-ID: <20261219160550.2496966-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Add the same PM ops as rk8xx-i2c.

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
