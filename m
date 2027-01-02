Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880269;
	b=Z2NpCkjE/D4az/dMhRp0h8g0935ZebhEyBQXtdZUAjOoYsIr410pTjZuxTgvftuQyRne
	 KQ1LWeWu8t82TTDuhmFNNLfz1QvClOR3A7CGbzQ/HoVbzrAZGWIhOnhb2/HqLle7VLDfa
	 gTelFoOcqJTgwtAIzi/g8qgNapoDBx137q/FBDPv5SefUtY4SXZALTz8seZyHlLy2u7fW
	 f1oeF0bJ4kRmyFVXg62YsV3IAKebA1IxPmU63HmJ+mS0aHOvodVfaHu8ym7sTRtQqiCra
	 /F8TDyrjLZbfLFIP1T89gvSP8UyyJXrFAJinaezzh4R1Q5+1+4diusdXG/d2o/3jpDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880269;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xhNrgro8NPBlyfUk6wS34BPxV1/5SihD9mpsGcscyRc=;
	b=khcG1XIA30pzDPRD/AKbPbPlF6ZJaHM9C+D7YTF30xazO+/7QItGYC091ry9Fx6kMLus
	 Ig8rWQ2GRD4u1hHtFQeSnkdRUgRNMKosifR/NsctJFj1mYENfc3umaRrwLk9fBf4eD1Q2
	 Nw8xOOLwskXaqWtu9lvf50ZL3MR0/OBU5UZZJhVKNuk6IZOuXcx7u5XjNahWc/13mcBVj
	 4Z1oVHFoz2ZAeICVlaXJ23X+CWgMOcL+dyOPyDcR2xD4COmNLSeeE9Wt3U+YEAGDhBbTl
	 D7G7qnKInQkhXacLyidzhOAa6SzFyxes/DHwjIBnTNBnRNheMs/rpsMbDcAQkvbbuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk5rGWzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66F9606A31F;
	Sat,  2 Jan 2027 08:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk5rGWzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38411F000C4;
	Sat,  2 Jan 2027 08:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880269;
	bh=xhNrgro8NPBlyfUk6wS34BPxV1/5SihD9mpsGcscyRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lk5rGWzu0QR7dkYSKufUCW8ZsLpz7SVmYsNQ7XXbSawZZgiCBxbQZmRIs+vOp2qKA
	 aeQrALHKcJIVYA5XnYX9mIF4hHKpP5ueEgIUzaARoTFqj+q6l4wG6fimlqc7nBt3mL
	 LChzyON+nFG9hj2xWKVofxE89F2p5DECpQ8ZI/eiMTD/IBlkhXaJWCu4L58neYPDg8
	 yOd6aNBOfVpmWVTWVPNrnvrDjXgUvaoNyJRkTdUzltXuyPUkiJst70ruIXQCaw1AQo
	 0f78t7Bt/j3TjGeO9QKNC5oCAKH62cIdF/eWAaxe3tu3MDjn/Rz5iarzS7WPgI4kFj
	 u8aNgD7HaaUbg==
Date: Sat, 2 Jan 2027 09:57:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harpreet Saini <sainiharpreet29@yahoo.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 0/2] input: misc: Add PixArt PAJ7620 gesture sensor
Message-ID: <20270102-screeching-flawless-griffin-f31d84@quoll>
References: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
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
In-Reply-To: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>

On Fri, Jan 01, 2027 at 01:58:35AM -0500, Harpreet Saini wrote:
> This series adds support for the PixArt PAJ7620 hand gesture sensor.
> The sensor is connected via I2C and supports 9 different gestures. 
> The first patch adds the DT bindings, and the second patch adds the 
> driver itself.
> 
> Changes in v9:
>   - Removed spurious spi-peripheral-props.yaml reference and fixed
>     property ordering and continuation indentation in pixart,paj7620.yaml
>     (dropped Krzysztof Kozlowski's Reviewed-by tag due to binding update).

Changes did not need dropping the tag, especially that I requested them.

Best regards,
Krzysztof

