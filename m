Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106784;
	b=l47MPIykXGAnKAMsnJ3uZetMnCHn7Qn6Ig88ZkFPox8ppBy7fnJPTN92W2xnlRn3nArW
	 KBLjniSqHeojrZcVsxuvXPaHT2fjVBl2P6HaV2UhFp9d5p6nkAtlPPAdZzIKC0AUAQ1px
	 VFQ+zCyI3YWMp27LnbYy/PbIwX/sNpZJAfEsJaX4ijpPnW9CmHgS5wzBlnO4R3t6L6b4M
	 Cnr6j4nAHFQdGpG7+uVfEpyDRkG/txphTSEi6tU612ZwcjB5PKSkC1+kl3ieaK7WKBF9v
	 cKX2NXdB92UmFnP3BZjMzS0EXGAjUNPMWP18hpFrdDuWz5JkmQsw2kWuD6uv4wZWbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O4p9a8NvYFfC+T7ilyeYmIXbfb96uFTp4+cI6ZS3lgE=;
	b=CbahHYTJS+hdhtKjNQlCpzoKaTQGorExBuEE4JicjfyoFOX/19hlwopFeNMR41UB2zTx
	 dA90GrBCsFLIzWYCaNmdu8xMAZXd1KO8ij3FeZCCC8Q1C+tSpWEB9jYZhcXTZOg8X/6hw
	 tf3tPa/YsR8idzNdrqgKuiN9pC3a+hYTqg6mq5xw6RUZ3X5gXj7H5s6YBwrZkNfpX5eoh
	 PMcc17wiBSlFLn9Ges5gOba55HFM/GL7dnk5RFa8NNnylQTdiSItRDzSeT0UHsZrBS0n1
	 Nbh+4NaJUtd0JZJNbMx6ls/JfB2t/1A1Q1LOcl/EoZwPNuYvn6UiGBZqBWLD9KX1Z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOjFAW02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DDB606A31F;
	Thu, 24 Dec 2026 10:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOjFAW02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D6B1F000D9;
	Thu, 24 Dec 2026 10:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106784;
	bh=O4p9a8NvYFfC+T7ilyeYmIXbfb96uFTp4+cI6ZS3lgE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gOjFAW025s0hwmDoBerpXZgjK26E2aui1vwmX+4YAO4L70woBMY2ff7ySP3lqEoxU
	 XH9v9Wl8PtmhDW4qGbnwsqnR8YDcK/xY/KDTEsUA8RbltqLXOO8wIWJ3lR88j90iQH
	 H0oCNLOigWy9khUbIeCod5rCMxJiDm5ldci/QWEP8RIBDA/FKkQIyOfzjlvGXOVpIz
	 KgbBiMq9aw8wyB+II/rJuxBpV7F6t2kx4PrXQBZpLro402CtmHykRq2kqS4r8hrMSF
	 2A61oziQu6Ry2OBQMlODFKAFqv+0vtrAETJC9/Csbs8x2P37gkrTh6DKm6bMiSgr7f
	 gXkgGEpMpMrLA==
Date: Thu, 24 Dec 2026 11:06:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Peterson <emcp@enser.io>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, Vincent Huang <vincent.huang@tw.synaptics.com>, 
	Abel Vesa <abelvesa@kernel.org>, Casey Connolly <casey.connolly@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Roman Vivchar <rva333@protonmail.com>, 
	linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845-oneplus: Mark the
 touchscreen as a wakeup source
Message-ID: <20261224-vigorous-busy-crayfish-8e208d@quoll>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-3-a8e05f66d2ff@enser.io>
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
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-3-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:25AM +0000, Erik Peterson wrote:
> The touchscreen on the OnePlus 6 and 6T is not marked as a wakeup
> source, so its attention interrupt is not armed for wakeup in system
> suspend and a touch cannot wake the phone from s2idle. Mark it as one.
> 
> This depends on "Input: synaptics-rmi4 - keep supplies on in suspend if
> wakeup is enabled": without that change rmi_i2c cuts the touchscreen
> supplies in suspend, which raises an attention interrupt and ends every
> s2idle within seconds.

Drop this paragraph, not relevant here. DTS cannot depend on driver
change.


Best regards,
Krzysztof

