Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355402;
	b=B8YtUJYzZEsVv2UcDsMGSS9vT5DwOpKkD8s0kNopqdR/LXwLQhx15qjJOhMJJdapScCx
	 +m670TJ6DfoGY4Q96tMEK20dXZjGOKj/QCwTO9VsXF9u1hLbICJv7o9bw+zRXFFktJSW2
	 zMjt9/iCletVlHD8K1oiWBDbgyUCtUWglWpkUHB12Cy0n3HPUUTRIRcjxWAP5fkWiDgS4
	 +QlBWULGZ7w/HtBNH/lzxy9+26GOD8pFp4Epi2boSC7dz5Sq9tl0X9CS+eU3+dh2jwujF
	 8JsQz8w+2hjWAfNSvEvjCxSKimbjNdVgTPyKbwndNvT+fbDbJPbEztrpfAl3z5345DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355402;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m5SeB/fweQftN2+K9s99y4VOf1Fzt3I7FONukV3nwvw=;
	b=2VuqW73DuWVotGponQHgS5j2Kixq+qk5SYnl5485OPF0dWxP//uLA58mdCgEyDu1vtsB
	 PY5r+kBXssWkf0Acy2PZ1q78JMMW803jfFjq+nAkaZ2yskC8QgTr83O1EgszolbkpzOw/
	 VoArma2qVwReTiIhAeR/6dr1SjfuRzqVIGwBD/SkxH9ICcBVMaBzXpWKPZ81oFxFtiPa0
	 l9dHeYunw3iAyuJGfDrQRPYmPTjuwF9zaxa4SDs8Jhp6HcQnXWUSb+0ufrzmRf7ratd24
	 a7E/avQ+jKXKyFBRbcEztIfJOEG7ojyiLXBnOTMZNzsyo6d/+a2eAbW8ftxZ4C04gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WCaY9Ib/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982C7606A327;
	Tue, 15 Dec 2026 17:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCaY9Ib/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0011F00936;
	Tue, 15 Dec 2026 17:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355402;
	bh=m5SeB/fweQftN2+K9s99y4VOf1Fzt3I7FONukV3nwvw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WCaY9Ib/fjDGDRCFbqXJXACY1gpcEsu7tE92xp0nm94iAD3cmhNBISeBCWJkv11/b
	 o/jfgqZxKuiic+p8x5DlOiXxUt20bIDWcNwDEJLVRdEy44Bby1i0v1JjyIJ55nSl8z
	 OcqBD2PZCILah/ZsJUFhh5nfeTSCCg1trj9Wsd5XOXs/gbDKrSHrOTz/gBWqd3iQP3
	 dqpAzENcZXFQ61f2EqjLHSnMUYE4f6acWxylyfrgprC9OKLjKa8QCm7iQFuZCniCwW
	 8c3TrRgUvPUQF87nB0qU90zEYt/rJj7rmUCUoK6NbQqN2VXjjGWiTlcCWA3+T54yPi
	 VF2uw1ywBRmqg==
Date: Tue, 15 Dec 2026 17:23:15 +0000
From: Lee Jones <lee@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	phone-devel@vger.kernel.org, Andrey Derkach <gabin278@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>
Subject: Re: [PATCH v9 02/10] dt-bindings: mfd: qcom,spmi-pmic: Allow the
 PMI8998 haptics child node
Message-ID: <20261215172315.GB87716@kernel.org>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
 <20261207-qcom-pmi8998-haptics-v9-2-96f5d7ab4ee9@ixit.cz>
 <20261207-proud-valiant-mamba-12ef61@quoll>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-proud-valiant-mamba-12ef61@quoll>

On Mon, 07 Dec 2026, Krzysztof Kozlowski wrote:

> On Mon, Dec 07, 2026 at 12:12:53AM +0100, David Heidelberg wrote:
> > The haptics child node currently validates only against the
> > qcom,spmi-haptics schema. Let it also match qcom,pmi8998-haptics.yaml,
> > which describes the older haptics module in PMI8998 with a different
> > register layout.
> > 
> > Signed-off-by: David Heidelberg <david@ixit.cz>
> 
> Probably the Same comment as before - this depends on the previous patch
> so your cover letter, or better this changelog, must clearly state that.

So am I taking this yet, or holding out for something?

-- 
Lee Jones
