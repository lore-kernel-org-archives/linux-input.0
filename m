Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435067;
	b=oLCeoDCR8oZph30pGCfd9DmkVTKWGJHTHq5jvz0VqmF49X5zWs7Y8Q0kgSnlueN2hmP6
	 OyhfPIfemC3sqdzzUjjdkqLfA8+/pSYRMQ0enMs2VQHMsM7q5xGIoUrncPuFDWvTa7mlm
	 JmtKmY5BVckMsm6phCwqL4k9Z8s0TKNC/VDjRmRcBIJTxMObvfjpvMFxDW4ZruA0Qxidv
	 N8oBy5SQ+2AaFQ5RLrSxuHB78Z4WJjgFXVFpE4K1rdKnYpjnFtEhxEn2LU+z3lUcI2p9K
	 NoOc+CSXwowH3brJsdjQV5JbazgymR8fv+cOqR9ETeQaPekaCX+Eaxr5wgd6Myokxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
	b=XopeShnJ9k3iXzdgAXZ3aD8iiyazeu4T/N9Sn7+x46oAz/kaeuY3l7mJ2HcD2TzBM+bp
	 5aMNjoJq5/SgAX9sMmS8AQK1t67Tk3RnRtHZ09p1N4+Bh0ACIAOIQ9b8K3mBJx+VtACtz
	 t6y2eLtNPG9u22f1r6zxrEHfRKiLGwZUF4KM6aUpRIDPzcRIPWych8BpD3aZO3fuvBF2E
	 nWb8wZ2kj7GGI9QE0Ti9DT7w1HL+VzaFbWmDly0mjN+XONg7pIJngJGkbi8YIf8cGM9cU
	 buTNjt7hxyL1uNjcSICUNiWZASHOF1mp5pk9/8C3xD9b1GRWCL91u7OPkfOxzhWubqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZtaecTk;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA20606A32C
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 01:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA20606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZtaecTk
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso2442182eec.0
        for <linux-input@vger.kernel.org>; Fri, 04 Dec 2026 17:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435066; x=1797039866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
        b=bZtaecTk6GR6SgQ66Yysh1Xh2T59xHye0nK8VvVxMoN22DTxYkx30/yzd0hWY0kAUc
         D+6Ln+IBeorb/VbVUUcHArF2Tb1HNco6k9wvIgZ7ldMSyaOmMg0xs47+4asVE82uvxAM
         aSVvQLoylJRkj39fOqt1JsPezQj5fP4nulV8Uc55PhA8q5arXLENoCbdk/eT1+rWiEOm
         PWeRUXPJ84Z4Zr585mC0PfBwXZNof1okKcwY1fPvQxNMQoelEjact0N7358iaxSfBhj9
         MwLVhzBwJNhJF2R8Hvqih4NFly6gg9K5zdHeWAKWKw3OIIfiFOkTHDzUcaHT26jrFwEJ
         mj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435066; x=1797039866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
        b=z9adfqisoLoFJk5hHhRvAwiAt4lxP9jLqxfOUSoaF0Q9WXBK94YXwyvzmkmrHa3zrr
         emCWlRHs8zpcwqLnzt92mGGcW61udChHtNIoEWI+9JgfpwnMxRU77xhTFMyxy9VlnzJq
         vJTvat7oOZH2YCQy6R4zN+mwg8yYMNq+9XA81Xrj42zmki1yNsPuphLZFMc7ArGhVvKg
         ZZE1oT9fLEVWKxhStBn4m/GGzfo9j2Il+RAA72SReuPC3gX1l1zycs/fkmCJzj9ktL7A
         yA3n8+CjjwDwJOjwNQai+3PA3FlyIhfZ5k+XHInRrxGKUBCePFhRW6/g/FiJkaFZ5ZXg
         mhHg==
X-Forwarded-Encrypted: i=1; AL+hErGiVxkifGZC+sQoIoRSHkplasgpiwj65pCgin2rNqlWJ+AGamW/Ub4WxF/MiySEy68S6zij4wI++LBoGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTpUK1L+5mQV42F6rRntx+GoRjaGUTd9tr9aVuiqkfKqEbqe81
	N7tjMSrY+Q1BlnRiMhWO83rLib0U17P5OybVHSuME0LMMEeUjiE/s6zs
X-Gm-Gg: AZFdTZeb0fREb9iluF6TSKtUIToyLuT6ws8ya8ql5tIDG32pBghn/T7f3aKDiRLKEI2
	yuWAIJYgbR9mLf08nQAHU2YX8FSJDnBtjP4WN6+uRweSAKY/R8329iLVeB0Zv8qsu+RqjkIemP6
	uZLYPqodMZSRjkl5WanxB7OutzkO5q2+GCJdn7vmUsCpCxN3EVQ3y694RlClOzVm9OdEibMx3er
	cfoW72SlU/GLU8AHhygZRLys2rbn0Xd1s0/1gp7xCitGblX/C1iAxbBJrMwRPZNdbSNbZIECdTZ
	2KT7JEpCefvZBMklfMZ+olDLOQfxFEcR/jpyI6nEoSpwUS5LwQTMBYyuLRzdnTr2KawrmH4+T4B
	w9/z7hZMcp2x6GY/AWpa+5XlcDash08rXgAGEDCzDc4dXCHjddjrnsYl+bi3HmV0U2TiKq/zuf8
	bpquxmlonlyvCtIN2klU/Trk35BiErqqmufuPzhN3/LZEbyYmADFQs40hXZR6a8GtR/zR26ahJr
	j/7bWPbTZ03g4LsTOh2Otj40dqraq8Y8q9vEc2887M1Ji9cVM126+iq9AhqOVopSYr58UvWkXtL
	6lBjOzcHJkPzwH5toU/tU0lWa8Q1hH7R48LF7K1p27eT99i3Ty5KISQ/L/IAX9kfzPTzEg==
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3724597eec.14.1796435065818;
        Fri, 04 Dec 2026 17:44:25 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17197487eec.7.2026.12.04.17.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:44:24 -0800 (PST)
Date: Fri, 4 Dec 2026 17:44:21 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: marco.mattiolo@runbox.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
Message-ID: <axNsBVyU9JV0I6I3@google.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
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
In-Reply-To: <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>

Hi Marco,

On Fri, Dec 04, 2026 at 11:13:12PM +0100, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Pixel 3 XL (google-crosshatch) features this touchscreen using reset and
> mode-switch GPIO pins.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
> ---
>  .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> index 1ffd17af3c53..6f9af51d8461 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> @@ -25,6 +25,16 @@ properties:
>    avdd-supply: true
>    vdd-supply: true
>  
> +  reset-gpios:
> +    description: Reset GPIO (active-low)
> +    maxItems: 1
> +
> +  mode-switch-gpios:
> +    description:
> +      Selects the I2C bus master on boards that share the touch bus between
> +      the AP and the SLPI sensor DSP. Asserted gives the bus to the AP.
> +    maxItems: 1

Does this really belong to the touch controller binding? This seems a
board quirk, completely independent from the touch controller.

Maybe pinctrl can be leveraged here somehow?

Thanks.

-- 
Dmitry
