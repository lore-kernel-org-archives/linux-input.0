Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411825;
	b=CnXOuZC3T7m41AP95yDwZCxU+ETZN7lC/M57bXTIrcTApXq0U+O9HaB35+D+hkEl03az
	 3ojYfwqK74J4n/nDA1lhFZ5SKznoOEqLJ0ZHBuzTZ6+m2+WL2UFdz/gytT4QYrxbFCTYd
	 AcfZxGzPKPWz+wlHmhSJDU/sSGKIIupyrw+5ZznXK3iCUNjJZPCbaxIazak75v0wDFZMh
	 VTzi6sAltTdfjZjoD1D6dwFIXlW9aOn1ExmiBCufZVHxXWVJWIccibP8Cj6XQO1+dG9ax
	 ICOyS01FVx8VZKQJI9kf/dAd8Nmc0ILWvepa5fFakJM4pQidzp/Ts/mlIKJ6rTUFKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411825;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gEUXSKtWbznS0ojGeW+1/apOYAeF1sSQLvACJkwJGYk=;
	b=wIfxVDvskdR3YVeszMmfY1pDKJADobl4Py4U/ScAgvpTpKvIlo+nxJFzdVeed9zn3FrE
	 anD2ZMK8tmWBRplGQLdHXOStzPFJI+mmmfUrm8vukqtbTCwigPvmEy1e+zUD/cNS8ggx2
	 W0975jzdtvQ4i6rrRNzMW58OB/SvgfRo9NtdX+PO2yhHcTlESZRWjEPvn5ZVltQIaUhsV
	 W7Vk0BKtLouGXm7afnNMQhGx9WiSeJhbp8FQ/7CYo18RuXYDTaYdt2W1ZaPgopj9yXnQt
	 2X1u+zWqhLxdi84s7Af7Cn16o/khgtwqVnZObffusOyEqGBJzAuR/2dItdPQAsPmkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeqoQWv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500BB606A31F;
	Wed, 16 Dec 2026 09:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeqoQWv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085AE1F00936;
	Wed, 16 Dec 2026 09:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411825;
	bh=gEUXSKtWbznS0ojGeW+1/apOYAeF1sSQLvACJkwJGYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WeqoQWv5H82DZc1/I7ZA7FUpVmRUyQQY0Mijh4mjG7ZEy7mutucXMyDSYqjHDcS6u
	 Hmc47QpG6q+iJxwdfqqgOS7pSHpbptbfeW+y5fW3OePADa+Ue0T0TLzkEIYXxzJQnp
	 y7w8mtfs+YOxSmjgXiRhKwoAKgeRJ92/sY1WCgoe3y7BEmMfJRMtZ6fC4gXLxltYMD
	 XFilS6+1BbNPvO6he3papmOgtj3hPvi4rgBX+q+K8+mXPC8sMNWWR4xyxlFCqz70ES
	 5eDqOnSgrNIebdspdukV7c/3UHZmHo7T0iWYjyAVivoTIujy/elrGFhZhbZmwe+u7w
	 bcVPE7bbAR6Bg==
Date: Wed, 16 Dec 2026 09:03:38 +0000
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
Message-ID: <20261216090338.GF87716@kernel.org>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
 <20261207-qcom-pmi8998-haptics-v9-2-96f5d7ab4ee9@ixit.cz>
 <20261207-proud-valiant-mamba-12ef61@quoll>
 <20261215172315.GB87716@kernel.org>
 <fd82b37c-a58d-468c-91df-87a7992cb47d@kernel.org>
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
In-Reply-To: <fd82b37c-a58d-468c-91df-87a7992cb47d@kernel.org>

On Wed, 16 Dec 2026, Krzysztof Kozlowski wrote:

> On 15/12/2026 18:23, Lee Jones wrote:
> > On Mon, 07 Dec 2026, Krzysztof Kozlowski wrote:
> > 
> >> On Mon, Dec 07, 2026 at 12:12:53AM +0100, David Heidelberg wrote:
> >>> The haptics child node currently validates only against the
> >>> qcom,spmi-haptics schema. Let it also match qcom,pmi8998-haptics.yaml,
> >>> which describes the older haptics module in PMI8998 with a different
> >>> register layout.
> >>>
> >>> Signed-off-by: David Heidelberg <david@ixit.cz>
> >>
> >> Probably the Same comment as before - this depends on the previous patch
> >> so your cover letter, or better this changelog, must clearly state that.
> > 
> > So am I taking this yet, or holding out for something?
> > 
> 
> I think you should not take it, but this should wait.

Thanks.

-- 
Lee Jones
