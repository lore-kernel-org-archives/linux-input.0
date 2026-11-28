Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908622;
	b=02jkh9B2Up7EPp/yY4Lm6wPjzdrKTOuJBFsxaWFwDR2uQ8yQOoYMYKmlhtfaR8tvpUJr
	 FEB1Ql6iiZtXpqO17MXoRz4PwJQ7SrlU/ar1EDbWD1D53UCbZDnQgeUWEZRFCXTtC2kot
	 7HGInrrr7Wt9uGjdgK3lXXUikGQ22zIhveIlJwP1pwAY2eTHAHEAtnRGF8Au5eWFqgmnf
	 w95FeIpFgzRg92VefBg0P24ar2pP/h2dUmJf/Q5CB938ktJosv07wjeXKTd2HLIwrlPJd
	 nVh97PPTyWWHx1wJ2zFyQjliJmzzw8sNrSJbWmxrJaCxdrTIt1BpEp7ArOGmVjYKlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908622;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Cbx5CU8tlpde7peU0Alj6J/DmFGiaE2PADv4pusaUho=;
	b=fGDo6TWacpaf9xf8xGptF6AMvgPhGvajWR7cfhXsVXX3ifpF64lJNc0Uo2kvGh0pPrhZ
	 +EwGgfY/IGyMR+VBBAWOu6rAFkpUdsdn+1z0pfGgiPuMU7tch/6SLieGMIS+nfm54w2pD
	 qE5Q2TI3ytcgzWgDMfU23gtx6nWU9SX12iYskHJkTG+6l3/+SJJuS0Z1dtGc/PhMzN8EF
	 TJ+5vZTQ1krsi06k5pag/rpYSnRGnfl0RNJimu603dc5vsJG+2+VXepOQCNrfbJhLEZkW
	 gMO6wyWM4mrqX1DyEpYxURvp5HY1E+pk+LP44aqen02v7cUYnOqHQJvq5S9OEoXR+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75390606A321;
	Sat, 28 Nov 2026 23:30:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD4A1F00898;
	Sat, 28 Nov 2026 23:30:21 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 6DB33180BA5; Sun, 29 Nov 2026 00:30:20 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Mika Westerberg <westeri@kernel.org>, 
 Andi Shyti <andi.shyti@kernel.org>, Corey Minyard <corey@minyard.net>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 openipmi-developer@lists.sourceforge.net, 
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org
In-Reply-To: <20261024-i2c-smbus-read-block-data-v1-0-19bb97467982@gmail.com>
References: <20261024-i2c-smbus-read-block-data-v1-0-19bb97467982@gmail.com>
Subject: Re: (subset) [PATCH 0/8] i2c: convert i2c_smbus_read_block_data()
 users to pass buffer length
Message-Id: <179590862043.309359.9680542011284659117.b4-ty@b4>
Date: Sun, 29 Nov 2026 00:30:20 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Sat, 24 Oct 2026 19:48:40 -0700, Dmitry Torokhov wrote:
> Convert callers of i2c_smbus_read_block_data() across input, ACPI,
> IPMI, platform, and power supply drivers to pass destination buffer
> sizes, adopting the 4-argument form introduced in commit 68f382641f8c
> ("i2c: smbus: make i2c_smbus_read_block_data() safer").
> 
> Because the prerequisite commit 68f382641f8c is in mainline now,
> subsystem maintainers are encouraged to pick up their respective
> patches directly into their trees.
> 
> [...]

Applied, thanks!

[8/8] power: supply: sbs-battery: use 4-argument i2c_smbus_read_block_data()
      commit: 0bb3e61a37251cd4b600db0932f3f3b8bf28adf6

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

