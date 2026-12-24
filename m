Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107223;
	b=XUXoIVAHwg7CdZFDnH5BY3NvWutW1Qkhk1bkf6nMgyLaDC8C4S3C9PYxltalmiBRZnDk
	 SrViVJ/7sDsZ5dL3juNNzDFStEy624pOFROz5RCGLzG0x92llZPJrc6X1zYTx3aEvnQLK
	 vjh88KcmQ4NSYFVGuYLaP5Wm9Nj5ISqAPgBw9YfgQYs9ajdRuU2OIUALpPxgMqbhWtNTW
	 G1jBgghsu+x79g4rzX6q2U1QP22OTYHsXjXaL9yIfOrYUuroW2Slt9Wr4DZsGL7KJWqWX
	 TKMkBaL3v+aQxufAHPHWXPKjibjxGbBOaL4PtwQfwRCOhlvvtQ9BET3P81A4tRrBxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eo05yP4wZZWH4TNgDRtxHy6WH2Z5rYFKi9XuRPY9RUc=;
	b=JN4Q4Jm2FzUNFb/N9RMcWaFbNpJwB3+uYbdgH7E2JxbkNuNVx+mzvVuDHeRv1t4N5hgm
	 WNj+n7xyItStimc4EI1zAYfdvASwpb9lwUebpP9QlEQhBWYkdAHBalLLM2jYRGGk20+mh
	 IeNhAgavh9ApAwfu75oUMkwK5czMw5CfZvZ6nUWbhhmOHW6/u6s2iJB79KSuLRfzT23LT
	 cg03ZpCkQ3xEC9xOGgaEv7aSnY15FRCUGN4jgpD27FbxCdnMLqmeWXNWolQVOlWN7uiWL
	 aajQYzhTOSpkU91fpdDhAp8rw6VX6oO4/wds4kZZ5KSG8D6fuEbYjxYbcKCGcLKIVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nptL6UT1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3327606A31F;
	Thu, 24 Dec 2026 10:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nptL6UT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC32A1F000DA;
	Thu, 24 Dec 2026 10:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107222;
	bh=eo05yP4wZZWH4TNgDRtxHy6WH2Z5rYFKi9XuRPY9RUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nptL6UT1SO2WOddfJhUxDHQ3ZE1C6/qDj69soDgxEXidztrJb8vuda+DN1FG7PVI0
	 wtoxBSsgVLq+NwuLlcHWyi4ffb4kF2ljrTkWF8fz4LttArn+4iadgZ86aTpbypnMie
	 Xp8dLsoapIuGrUhe6nCb7z9GDTW1GrUnwFEI9iHqaCEQeHQXmMXGt96f3AQmbub4W/
	 Haczr/oy5QYzQf9faIvGMVZL+R4s71FD/+exDFh/Ip9dP5GqpNORs1jb3gXF198IoG
	 WrCjJngSuGy2QHpd13Id+Ph58ZAOxGdkcUuWvarMz57dfaYavswX72F1XZwEDff4St
	 m11Gx12lBiGsQ==
Date: Thu, 24 Dec 2026 11:13:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Peterson <emcp@enser.io>
Cc: linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Casey Connolly <casey.connolly@linaro.org>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: input: syna,rmi4: Allow wakeup-source
Message-ID: <20261224-resourceful-emotional-lobster-bcc9d1@quoll>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>


On Thu, 24 Dec 2026 03:22:23 +0000, Erik Peterson wrote:
> An RMI4 touch controller can wake a sleeping system: while its supplies
> stay on, the controller keeps sensing in its low-power mode and asserts
> the attention interrupt when the screen is touched. Whether that wakes
> the system depends on the board, which has to route the interrupt to a
> wakeup-capable input and be able to keep the supplies on.
> 
> Allow the common wakeup-source property to describe such boards.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
>  Documentation/devicetree/bindings/input/syna,rmi4.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




