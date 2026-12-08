Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749310;
	b=sUK4dYHppSvYqfUJZbQCpziRjQbvxaE6lcjbCBIKtov+VCr0tZ0oTaJgIZViHYYUl4lO
	 wVhvps/sZ46+9eHmG9P5+C+g+ZNaq3AietfbC4KZOR/TtdC/um4Fu4WAJBomaGuxf/Dmn
	 vZstN0Hm00QeQlC1FJFTUm3e2JBJ5WhB9FxGx5Jk20Eo1KGFaGvH598YAeGH7s1PuTqnJ
	 O0QZSMbR2YyKkvSVr0E2ogQgF6Y5cfFkgzvyy+1+KaYSB7ckjDfWVqT04W3G5A0omgPC5
	 XuSxGOHNnzxngV1WgQtnA9H/5u0xCxvnL9RMyDGNYuMJv3Zz4vzG5rfQCmOZJSJ9d+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GW5n2+gV3Wcr78zYN/Us5mgIc0w2EuKv3paUEe1hYAs=;
	b=sJYoKUYlGCD46LdzD5NLuJ02/lgL7QbtwedwKpvHEyW7wCc5vSbT3uZRDEQ1Jf7RjOXY
	 LN7vHpwLmoMh4pUFWN3P6LpPsrKqq9jqmQaDXG69J05KcZVnZpikyqovNcbGvPu9OGPhe
	 a+qg0GCuDYYVAqjHF9TbkuRieUGRk4JTTB2c2y6Kv4aIIszGm0Nh2w+CnM19/wmZuVR+0
	 OlBm4dfNGdXgoAus/wxvGOpGS1JQtxQzsIIW5rpkEiEE5PEKJdkIQXIOpv1gj6RJw39Bu
	 HwrXHY07oFsKAWw/ZRGUKf22pYBMQAzzNQCwWmpL0j0JPkvLbz0iwK7ejB6t7/KZp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh0w7UWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1CE606A680;
	Tue,  8 Dec 2026 17:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh0w7UWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897D01F00A11;
	Tue,  8 Dec 2026 17:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749310;
	bh=GW5n2+gV3Wcr78zYN/Us5mgIc0w2EuKv3paUEe1hYAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hh0w7UWjNuIrQL2pkLLiw0yvqlb7vRtuc5Uxl3Np2AKXcWnVzVqbB2k+zzaGd5aaE
	 E+q40lyCryf18Ob+xCNnEpcmtKOcXfstgtbbW2Bk764ZQ/wertZk9N8s3+OVMEuj0V
	 eEfPp1mM8IKryWqNJHWjnY6VfpExmqlQ3I2dIoKq2fuK4nhF8g/AEZZtM/283btADy
	 NuNTz42GWFUyVUU2S8jP54PvLjo1UxfFpxn6gw+XV55wAZRUDGhzB75RLX2RV+53Wn
	 nvI6L+jWwcYc2gmpqGMf5hQUF9cI353W8xKXqZQCaOBDcRTItxNpE9xzy2urmjGgnE
	 NXFXORVQODQNg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: Re: [PATCH 6.12.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 12:01:20 -0500
Message-ID: <2026-12-08-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208103526.781787-5-andrey.misyrov@gmail.com>
References: <20261208103526.781787-5-andrey.misyrov@gmail.com>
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

> Go to out_release_fw, like the other error paths after
> request_firmware().

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
