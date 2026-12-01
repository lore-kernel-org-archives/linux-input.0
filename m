Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149920;
	b=KybVGsnXyHpk89c60vG892OclZoQ2Z0Tj7t4njMrG+1puV2lE7fNeTiXPHKGyo5mhcbR
	 3sYqovyME5t3HY4pAhN+5NZzRaexI3wokpVr7nczfmvJfz1BTfpaKj/Op6m25K64JicjU
	 uTrUHRINvHHxMYiZUNTcnikgxNtwm3vMJwe+7imIWJY3m4zQjOomQ4iFvW/aCcVdiQEmf
	 zX9NklSgU7J9yie0fMDMpsnudTaNAu2+DFWceEtOupHASGFK8TImlgno4GaFioO5ITcjn
	 xvhvRe8LnynU0fqWAEWbDE6asUnu/sLqQf55Xs2aS7IIs2JFBro4GoG4EJqaFETSIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=75lFa/4fMKCWBZ6s5hE9e5wEBd3CUcQoCASonfGXRSs=;
	b=LxJ1OvJAUeWjf6Ix7QB8yvk2AAKSbcpHFMS+Ii3wcae/2jl5JMAzCWh06RukOMZv2OSG
	 AOJvuaHbzfieyi1lluBgflL/02bKdidVSRGNHmuO4H9L16EqGKBXCv7fs2SUSzLeKr38y
	 fq6kM5yvla9gzFpT8aYNF/Kpu6542Ran+xwq5S3i+jdQHAwIQ4vgbQ7wqOji0JGOSXE06
	 Mt+QKVOAj0GeRK1d2eXLtx639EMR2C6erM5qT5lAMHL4SxU+0prQyvOD3dEUAPOUPxpAL
	 RTVCUtio3nOshn7Cf9EGdX3I2rjMVl4uMmoulXqN3GoyN35snHO6qLNIWMEwNyO/HMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GylihoyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B51606A31A;
	Tue,  1 Dec 2026 18:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GylihoyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A861F00893;
	Tue,  1 Dec 2026 18:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149919;
	bh=75lFa/4fMKCWBZ6s5hE9e5wEBd3CUcQoCASonfGXRSs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=GylihoyEQodI8ndS0y9SHTS9T+XKWQpdI0SzTqqmB0grRmFJpxl89v4QGeQhbcesz
	 5wnFfxg9Ya6Yoc61YnjwK4Qpl1BmNuxKrGGAiYQTCIwGTeBNG9thCzskMdroTsNnRf
	 P8lRD2POQMOiZbS9anpd3GIawJjUC7zBAndGUsT9HTm/e9gMByOWptrn85RuqInOo5
	 BFDzoquadQfY8AG2T0MSxAkMzwTFu7e1lpEDv4bxzxuzvZX5hyKyNHUGkYksEwFART
	 dtgsCb/8EoJJtjrFrdc/oDQFnh9Obn34rBPZ7sH3A/8o6B7jcHF4MDbSocS9aDUuVN
	 4NLG9NlSZrJMQ==
From: Thomas Gleixner <tglx@kernel.org>
To: yogo.0917.sabu@gmail.com, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, Daniel
 Lezcano <daniel.lezcano@kernel.org>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, Adrian Hunter
 <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Russell
 King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Alexandre
 Belloni <alexandre.belloni@bootlin.com>, Linus Walleij
 <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC v2 04/13] irqchip: add SiRF AT550 interrupt
 controller driver
In-Reply-To: <20261121-at550-rfc-v1-v2-4-b0309d0789b2@gmail.com>
References: <20261121-at550-rfc-v1-v2-0-b0309d0789b2@gmail.com>
 <20261121-at550-rfc-v1-v2-4-b0309d0789b2@gmail.com>
Date: Tue, 01 Dec 2026 19:31:56 +0100
Message-ID: <877bhsq2cj.ffs@fw13>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sat, Nov 21 2026 at 21:43, Yuugo Yoneda via wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>
> Add an irqchip driver for the SiRF AT550 interrupt controller using
> IRQCHIP_DECLARE and a linear IRQ domain.
>
> Validate the chip ID register before touching mask/level registers, mask
> both 32-source banks during setup, route sources to IRQ while leaving
> DSP mask registers untouched, set IRQ_LEVEL on mapped descriptors, and
> bound the dispatch loop.

Most of my comments on v1 still apply.
