Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052125;
	b=Zn/SNEdzXAXJzrYE9euj6nJ0OZ1BgEaGuuRVGE100IsQtiZpP9p3yHaMMOXHS5T4CBeL
	 hxsDyC0WWTVxqHNvkqX6t5wZ47yX3CcQvDc29ydcGS+oCBvQqbP4MMFdwFf4vd0ER9mkp
	 ciWGBVWhCgOjCe40wNXLpOuQ7ISMaRyi8Ly5+c0vqiVzIej27rvdOwXD6jS608RTooWxQ
	 PtUdr2Xf1jIo/1bK5QxdfmoRaaSzNw67I8wfTE/LlUFxBJrO2XpEPLldAzP3H1l8Cby3G
	 4iChY3NVK8rrZv+tPROAzEt2LptXUcVGIzQPj6XbAyNzKnwjpmad5+ob94zc/4/WqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
	b=JvgvKvFIaDWQn2yoyY4RlGB/jdiS4zaREwgCmDslVcCec02l+FeqrPmcnyJMuUn1rbv4
	 lEsagTkvdqdGcbcMrvMT/7j3zkVr8I7XfUgU54jWsBIb9bcc6oeMJPmYfcyT/OaxQfDy1
	 nM6hY85yUAL72T5meSV9xUuQN5+deW83+jsDqmY6LRrRlb8dUnIMFHqV6288K837BkdJh
	 jZeH4z/IupKunJ+hGwTOCPN2BNAR3R3UK3dzixAS1cZf67k3GUsNC7ipqDLiWmfeOUGHq
	 iuBe8Nly5ruMuQ5Dq6/aWug1dlmgrd5S+R+GKtXsE562cMXbms4NcJUELiEkxdFWR3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D91606A325
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D91606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c14f3dab09so5144160e87.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052123; x=1796656923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=BdjVdZsLIe98ozG2oOa21RUnBu3YM7ko1ypV670QR1lTMY9JtULb5QPyBsE83z3J12
         wnrlnMRtVgO9GAaU3QnJuzJUZIoZp2vhoLPRil4LEAdh48UckNS+NygPCCG4T2xDRXe2
         4emCimJc2LW46fI+iDb0Zi76RspnW4tifXYAXfBgsR3pjcV4GMZy8XfwQTnuHjJfbhFb
         ANcPJSUZcWUHFY9DghRdd9dZ4D+5LQmAWL06Uw4loErDK0mTaR/G2c0MlHWeTR4ieQ5G
         Fal/xfBTFOlTYaanKzhOxQp+VE/8iXyNXRyYtEWmF8jw89jPUNghRGpqUberx1WyS7rj
         BBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052123; x=1796656923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=pZsxdthiTwm8sefKfm+idGNxlgYHWlifJo2iC5g8rOsel2UEoHEzDWdijt3jbe3Ef+
         TD5l+px4vIvYvEAz3H8ZVg40rBHpKg4c2BEbnN/PlUViWz5AESqZD0gp1+ewU1Dwf0VL
         ui+yTFrJxGb4XOqZu6aUWABu6ZnVZsiTQGQrotWamTBoOZP7d6LOsi5yCHieC3t3HCSR
         rIv7Z95SanIFT2n6DP4tyn14mNK+rBad4VgtCXFC3f8yRRNewPH62mpuFeDMx2Vb86H4
         sW2t4ygoMRoCHW1nkVvrX+w4XUxp+wSqZdU3jeDo1YjWibc9KcHngIoE2AvaqAIAMLKT
         2+Yw==
X-Forwarded-Encrypted: i=1; AL+hErHyEOXS3v9SjQosCGypQ92YkhdII5vk+GcvyIJhyH73xnBWVLuAyF0SJV3UH4wosrbQJn8a6dBMONRfuA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+TBCUarmAllDCpVkeixm20nPnz95NupbGdc0BOGPrAlHdTTT4R
	QfvBCfvf6ufZk1qVWPP7L2ItYxnSFm2n+OQ3a/Wy1WyZEVLJ6D5iHqwl
X-Gm-Gg: AZFdTZcx+Geq8hNbrbIzQ8AG2xK7TLH645hpMOmoAS0yhh17OBMCuZZCcmYPH92jO9V
	vwtC8ydV14ZRB3w5IXSnxWg+LAbuvJHkJluj1gCeCi17jq8e3NDD5V7BS2eoUZEEtU5Fto5h7yl
	Ei7/eGuLQ61CNz9+7kuAeNVtLKI4QMU3F4xaXP31Tt0uyreQ//AjPRNd0BCOoGOKEBhZvXhQMxq
	Pwpr54QHPOJtmSFGQbgibqyE33jE3BHtmXrj1FbUBIkfwgbfdabi8J+IiPeuIt++bICZO1qZ/Ej
	sIRUcJN+1LQ7VzruMd4yS6RSz9AJ57mt5GXjmkisWVPcDuUXpsVzVnNvBWMy1x0CrudoO92w7D6
	JVXNCBG122RaP8S46S5f6zCvH47SbgV+4EbCb9Pw3iI/Jw/5/cV7GgM6caFC5TWMsNglW+jn+EN
	W5wIkaNHwUa/priK3EolWlxiQckgRLSyTR7NDhHSQ4KLDOv3KyCFC5uw6Qt0oNXh8NF89HMouiw
	8f3vGJPyeCOpIoILgZtsX9wedn6eDfCxHhHd4OMh4lNmNaPldIUxY5+GG45FfINU7HqjqmEGk49
	6ZWn066vnFKtdhYqB9+D8x+H34l0KnE4jZSxE0uMogEwpl5Ea2eA2Yk3xPtxe9qWjkdBOasD0ug
	96aielWVg9w5cXadhjMVdqArgGTllyj7TIL5rSprz4U5Saa7rOmP9thbdsnPbzxGypeNfdKh7to
	miZEGR0lIQXoTMym7WFcL3Q1JgK8RoEyd7PC9u70BfNtM4sx0LM61y
X-Received: by 2002:a05:6512:304e:b0:5c1:4d5e:90e2 with SMTP id 2adb3069b0e04-5c1bc7c9f7fmr8785630e87.27.1796052122645;
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 17:21:56 +0200
Message-ID: <20261130152157.1120287-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:50 +0100, David Heidelberg wrote:
> +	return pmi8998_haptics_write_masked(haptics, HAP_ILIM_CFG_REG,
> +					    HAP_ILIM_SEL_MASK, HAP_ILIM_SEL_1000_MA);

On PM660 only bit 0 of this register sticks: writing 2 reads back 0,
writing 3 reads back 1. So on PM660 this sets 400 mA. The downstream
qpnp-haptic driver also allows only 400 or 800 mA here (ILIM mask
BIT(0)). The stock DT of my phone uses 800 mA, which feels a bit
stronger.

Other than that it works on a Lenovo S5 Pro (PM660, ERM motor) with the
8/9 node: rumble, constant, sine and custom effects, gain, and unloading
the module while it plays.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
