Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683015;
	b=Cq3WJE26dv59yO0KThD6y4HLmIDhHDiPxzgW28rlIXghHpuNuQcIVkiTvSGWMWUZY2nK
	 X4CJiYIRn20pL+KGHiTO+vu+IZ9af81MD6DxF/gxbMJGX+/s5SuFlWXczhhfTe63/LNKf
	 +Eqq9gSDQcH5KkBIg32mS+gkXBzcZpvOz3QDQmQv7mO7r2y3ECzS3Ii8B/kQ0Qxp9P5FU
	 +XH1S1SUGu5dm8EAo/cCxDTUV3O6B/YHyKhZZYG13rCsAnWN9Ci1yEY7EFzkj7blzs8b5
	 3WWngmAenJ1Vz26SbzcEKivb617441tiL/g2nE+TEVYRCmtplTCcItjFqSpppXf36xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683015;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nyM6lhIm5WYWbLfSK5KTCd3bnX85dKeSCFlPZrIFkHw=;
	b=Yj2oq1tK67E+X25hM7klmnBMX8/Mq/ac2wodhTPaJHEn/fGoHTlOcFr2m0NaMj1gQQd4
	 IjvqO7hjoIGFsfjXr3iRPME5djE73qvFR9yWPeEuhCk7H4rXFJBdTuqS17ep76IaiKwOc
	 LfYurhdr11AFlWs7J9/gFpBd9YCUqZb7dIxZAchFuZ0Vguy7DzNPXmyf1yh/OoPrhfj3U
	 AqwIT2DwUXGwNk/qSIqXdkyDgh4ylqxMHjujnPKcpKEDIG21ASire0xjA8lVOXCpYUQAJ
	 BW72MQuWMfh5QFSsLagmvtgtaJm54dJ2rnoHmET2s9XKzE3TevjtjpC0yI6dqk8bBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OI9zKY4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25509606A334;
	Mon,  7 Dec 2026 22:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OI9zKY4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA891F00936;
	Mon,  7 Dec 2026 22:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683014;
	bh=nyM6lhIm5WYWbLfSK5KTCd3bnX85dKeSCFlPZrIFkHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OI9zKY4fWAPm7CUy4rLzesWwPtpN5g9XidgGtt1BB4IbcivoggXW6y9s7hHSo5jGS
	 VgElOlhbmN4VEI7FQA5e0iuNMIlTKfXMwENedfdQlmD3yGF17ve3LMYIwDNAJED6c0
	 FRO3D35zJY6/GS6MCpBDQotAXy8sO8/flXw6wSJen04trOCKeyUHEH2DNjfyJlYGW6
	 1SiKt+Ega3po7faVqxFEQ7tdY2tIFkGrp7ERFqevZ8g3E9lwEvGvRorKlohgQU3Yu7
	 O80uWZwcYr96maWNw0IjmLuhHH6isZODS2foV3ygM6ukW7sARyDRQptMARiARv+AeN
	 QC7JhEmU+fxLg==
Date: Mon, 7 Dec 2026 16:36:52 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: =?iso-8859-1?B?TW9sbuFyIE3hdOk=?= <r4nd3l8888@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
	Sebastian Reichel <sre@kernel.org>, linux-input@vger.kernel.org,
	Alex Bee <knaerzche@gmail.com>, Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andy@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v8 03/10] dt-bindings: mfd: x-powers,axp152: Describe
 AXP192 regulator properties
Message-ID: <179668301223.3545887.8661990911935384095.robh@kernel.org>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
 <20261207-axp192-v8-3-26fc6a4890b4@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-axp192-v8-3-26fc6a4890b4@gmail.com>


On Mon, 07 Dec 2026 13:39:23 +0100, Molnár Máté wrote:
> The AXP192 was added to the binding without its regulator specifics, so
> AXP192 boards fail dtbs_check:
> 
> - x-powers,dcdc-freq falls into the 1800-4050 kHz branch meant for the
>   AXP22x and newer, but the AXP192 DC-DC runs at 900-2025 kHz with a
>   1500 kHz default.
> - LDO2 and LDO3 share one input pin, LDOIN, which has no supply property.
> - N_VBUSEN is an input on the AXP192, as on the AXP20x, so
>   x-powers,drive-vbus-en does not apply.
> 
> Also note that the AXP192 DCDC2 takes the same ramp delay values as the
> AXP209.
> 
> Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
> ---
>  .../devicetree/bindings/mfd/x-powers,axp152.yaml   | 35 ++++++++++++++++++++--
>  1 file changed, 33 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

