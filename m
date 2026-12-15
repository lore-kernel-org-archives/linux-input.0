Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310858;
	b=hszWRLxv/iN2eZqdCL1TOcWEbq7OoDuZOXBLqZn20MkA2r25tXBPF7yxWCIe1NbYAWBl
	 JX+gGB5xUtZZ56ccXZ/hbdF6hSRZqyFhf8q45rjkx8DbzfPaDAaHRLBO0F43K4cwgpRBL
	 XQ3ye9uxq5XLt3ayvemapdmHLH/XV0zmWXGKiijsfEF26srNQLsMxCUeFuQWjDf2Yewne
	 VnFtp+pc40AHoycjC22D0uur39VV1rhnsoaRsT8vl1C++TJJvtcAt1+UhYzYM05z8oitB
	 ie/vuR6GmwYvn51sxQQugnWSAvDdMW4X57Ocih80MOufv3pRFFEFdYPfPzSGG0hIjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k/FO9PGO0UQq0788NHecEuHQ/hHK/QroD/eyhEf6Py8=;
	b=17KdYZj8DI3xKAaqPBZAgw0dbQpBhYLY5SUpHQGEeNgeZHD7ubQzwjMUbRtINH2WRyz0
	 TEfyDOHnpbYL+EYkb9SkxMvpj/+oWTO20M8K145Jhht5EGrUM/j6omSLCNo8hj5uHziZN
	 lAMppcAY+tS3V2hNcJTI2iWDL+cUI4fyW9xRh5wj8/SEilTeDPqtnfxjsjn3asmcnPd33
	 9DHYULcnMMlvzBXIYLi8NCF/2E7LlwiSa90/PsGgi9JziDZiP0fZtQ81E7caQM2Tt20ei
	 z9PeSbNei6fOLFfGyn89sOzG26gRhlg3R8q3ko2HCOQJ2OQIRDoaPZQhie7bTIkdWzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4GCnGgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A92B606A326;
	Tue, 15 Dec 2026 05:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4GCnGgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1285A1F00936;
	Tue, 15 Dec 2026 05:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310857;
	bh=k/FO9PGO0UQq0788NHecEuHQ/hHK/QroD/eyhEf6Py8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R4GCnGgueWOkouRlu0mkSUVvVH70A6lNCOmzbkkwJd+iNexWFD0YZu4hjYhYahV+k
	 QC85p824C2MPp7gjqQJNmnRyBg0DchKqryB7AjRSr2J5kGooicRi+B3C87p36o5bXO
	 fooLeayuyET6khR4EOSuyLjkecpwJk7lgMie5BkiSpx+y6RFOUqD0LQzHc1pBDoQgl
	 BOaQrxlQHSz+0gE+HCC3Zm5wTlW4iu59Jn+B+SZBh2zRuq7MbvEKVmBDmE1OKEPIds
	 EoQ+Jpdby+FoRnjP5JmB8kl9sZkzsh6Ax+XAHjUfxAqeuOLD8pQdhoxmGJJvvkenoC
	 Qs9jmD1tyw99g==
Date: Tue, 15 Dec 2026 06:00:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Henri Ommer <henri@ommer.net>
Cc: dmitry.torokhov@gmail.com, job@noorman.info, Frank.Li@nxp.com, 
	conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org, linux-input@vger.kernel.org, 
	phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v4 0/3] input: Add Himax hx83102d touchscreen support
Message-ID: <20261215-sunfish-of-exotic-relaxation-5723c3@quoll>
References: <20261214145207.7626-1-henri@ommer.net>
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
In-Reply-To: <20261214145207.7626-1-henri@ommer.net>

On Mon, Dec 14, 2026 at 03:52:04PM +0100, Henri Ommer wrote:
> Hi everyone,
> 
> this patch series adds a dt-binding and driver modifications to support
> the Himax hx83102d touchscreen chip as well as Himax hx83 series
> touchscreens without a reset GPIO. All is tested on the Samsung Galaxy
> A20e (touchscreen devicetree support will be added soon)
> 
> Signed-off-by: Henri Ommer <henri@ommer.net>

Where is the changelog with lore links? Please use b4 to post patches to
avoid trivial mistakes.

Best regards,
Krzysztof

