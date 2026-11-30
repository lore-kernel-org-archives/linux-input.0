Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047152;
	b=FIEHCfy8si3QLDHVWErWNjju8YLr8DN4rz/2cglrAB+liCE9dlf+qhobE4Qe6YJhvr7z
	 on/DE6w9DpS8g989Ul4aBk31nyHlZW1EshGwDFR6VjRSGAeeXXLT96LdXSdDPt4f3yACL
	 AeqJEz0mxrXrkCDotyHO5naUcGLreNr+5DQzE9HdblE+sIYqfYdHkkv/knquxJ/0Lcuq3
	 E4JI9MrZfD6tPoqI8zBsVL78l/0Ymq5bDPlmjs2ha2lUqPKlRdHjd4Y+s5jOzhGQpgc/b
	 XwFOnlOXjhx9DH5f4gVy9jquvE0EeCO4FLgAE2leMio1s257Zcl2NoAYq9LFtvEJZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047152;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=mjh3iDy77a1MEeDGWxmyDbSSym3WtX0EJCzNze5nNHc=;
	b=H4Maaj47+K4G4BvWdj1rq6lKlIMhAGUo+e3FTuR1JFQgiWoC2k6L0r5cCwmQA57i0yjr
	 aAV32GV8kJlYKUkgVrElJqbJT4S8EmrU89OX6oKbh+jn/NGzDQN/bCAxSaEGYklCEq8sw
	 SPBPep67e1xN2134xj28jZKlepqHXnzoOrqwmT0u3Cb0EgJDGfjEI4Lq2zbZqRqpDn3Mg
	 d79AZWiCYk+gHwARoAYHZX1jY4w9DfQpzVCkFotDyiWncFpNYJzFr35gAZBIF/WdHqugm
	 pHY19NVHjGgfjh7jzvy+aPADhVCftsOCk8i9V0+IOWDcvYzoSTbhIIbQtfzRLaNyc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loGvRBsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFCE606A689;
	Mon, 30 Nov 2026 13:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loGvRBsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6331F00931;
	Mon, 30 Nov 2026 13:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047151;
	bh=mjh3iDy77a1MEeDGWxmyDbSSym3WtX0EJCzNze5nNHc=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=loGvRBsnMKxw/PWXtKA43oQYrltCB5bj216/FWT7KTANgMrCriiKSzDGOldgcIAWp
	 CzaO2qwdJyaR2hXQp+0nG6ruFmusOjYSkYaZAz6ERTj+gcc250u+d7u8heBLGihtBA
	 3eTek0h49lof4ZicYI2+3wLZ0Z9qGgwVCaCfxZFoA3D7DjsIDsAmFUGsHiuyW2zM/F
	 L0s4cjTRd6M7Za6mI+2LUOTP+ejIxP83yDmgld+7hgT1jTiEWv9LKvGURIJZsOrxod
	 6d4MXpLuxKds5EIBQr3ujFr6yuEysBDHn/MZW0sb/ozM0EluENoW4oVyWHniq/c/Jy
	 cEDQRYSYjaU1Q==
Date: Mon, 30 Nov 2026 07:59:10 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev, Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Stephen Boyd <sboyd@kernel.org>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>, Lee Jones <lee@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 David Collins <david.collins@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, linux-input@vger.kernel.org, 
 Casey Connolly <casey@connolly.tech>, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
To: David Heidelberg <david@ixit.cz>
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-2-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-2-a64ecd72d3bb@ixit.cz>
Message-Id: <179604700238.3823087.9058717700275192044.robh@kernel.org>
Subject: Re: [PATCH v8 2/9] dt-bindings: mfd: qcom,spmi-pmic: Allow the
 PMI8998 haptics child node


On Mon, 30 Nov 2026 01:13:49 +0100, David Heidelberg wrote:
> The haptics child node currently validates only against the
> qcom,spmi-haptics schema. Let it also match qcom,pmi8998-haptics.yaml,
> which describes the older haptics module in PMI8998 with a different
> register layout.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.example.dtb: pmic@1 (qcom,pm660): compatible: ["qcom,pm660"] has less than 2 items
	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261130-qcom-pmi8998-haptics-v8-2-a64ecd72d3bb@ixit.cz

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

