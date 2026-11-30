Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052126;
	b=MJIo2bc5V1V3FclnrpCaMgP6H146awWwznBUUVTbYzGn+zINmztCHegrWDIYw9BMKVtb
	 FP+6ujPE57c7x2SGycE1zST0/h5Bvc6Cc9C+6jiWuusDScWafzFu1OhuT4AT3DlLKMIja
	 wxGe7xZfBa1o5WGYYizgCm7Sy1apw94uYjdo1v1bYAfqyIdFz7+uZXdsUefFpwJYEtclB
	 lMHZwtnuFNoaWSw5blm2ncdJh9682Cdf7B9TQdUAIP4MuIlpLpZxzHLhOZI17oNEzcNs7
	 Y4AxwbkdorHObJ2BxCQJKrD6ZrI8pT0nRnxHiqAN5G14w9ZXcQA9jYhCD0xTvRBG5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
	b=FTK0urMr+NjV03Zowt5jUYkm7eGaZ3p/8Lydda/yuOPoX33sv09BylkU3i94ga0+flIL
	 7MXfYgRdcisoWPtdb2uvfTx4CzUQNhkOZ/Zgge5o/Fl7x1bdUpdp7k3YPCFgL2SEtZ7N6
	 AeNqpB7ahTDKVTyjmmg/e8WVBXOvzcshIKsPUIzgFQWDZnV3ZeDx6Ncgp/ej4IlrwtTOh
	 clBCkfTyU+AZJUZl7opoP3u3fdeTO8dj3pS5W8gkBubvgmSvCEvzDd9xDeGgI0u8oIFJw
	 JxBtwHh50BQxFGdgxkT96IPshqrtP+kkaihHFG+ew4Ao1YZ5UNCKsM2WDeO3VBo+iZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B024606A6A9
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 15:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B024606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c14470729eso9492671e87.2
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052124; x=1796656924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=hx47CPH8tywz+i2N6ucZRLDlORkzFGXUNgrYh38xafnUP5gpc5sJc+v6zlS0rM59vF
         9EU7zyUd9P1rxDGtPUE8K/SWfKRdefYZchwtH7BXqDvEtwIGFlDWaJllkoLeo2M83o2p
         plPawixPfssxWpSw6hbr8cgP7AjwWdqALGIT17V9+WI1LQF9rxWeSbEMOtvpajM4vYvp
         dn93ylW3lL6BBcJotfMiGLUMyOIWERTHbPL/ePgvZwjJ71ljsoxwqm1Q0jR9GBBOqhKG
         7WfJKDmHkzleML70sVzme/Nf5YC/Pez5rr9c7p05i7kiKPT2s9SPCVXy1e2s1n3z2H41
         HTOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052124; x=1796656924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=TUxgRDsGdJbz0H5dNuFpgpR3sOQxULull4MkixNEKO4vR34CBAv5mFvEr75+0dhX+0
         R0IUw3nO3RNU4Ebhi+39fE1Ja9YKSX71zLN+NAKOxVc3zYaJAh9CUU+6AWv5wh7OFaY6
         268SH5vYDntyJ0D5txaUT9UVs1uvLnv8/tiX/xos7XKqgRrm4qVPzr+p/nZcWafWzi8S
         Wcwsq/KyxppZ2Dxh8jWhBi0cLB3iV/Hr7QIf+tEeeLPIuC2qgNCW8UUNijFerYLGerL1
         iiJ5SOxvVY7OO9PFUoiLW3WGddGy4uFDdC7bfuA+t8OruO7wAMypmxIYvibxrH5HND+t
         znog==
X-Forwarded-Encrypted: i=1; AL+hErFjzwcxJ9QfCl14jorxheIDXfY/MUVKsf8py+FLkwa/LOf7Nvc2QHXaUWCx7hzkP0mhvpI1s5QcocN1Ug==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SIME8kTIZQdZj7XyFA5bUKn6HdLOWRTq10dtZnpmlceUZgMWi
	1sB18w8xYawrdXGJ6kcY8Pdy044i98CLWogjQ0W3zJWVdxdEGresoYHr
X-Gm-Gg: AZFdTZerJJ5W/mI4QND4AR38Lea9h5l3+975zeeDwj3/EOKcgbULm6EOntL30+DDkh9
	NVgb1AtE5Utm0GlAJK/Yqrxdajs/AmweLJLe8BzcOxy6e9vwN8Yom/i70bNlXjFtcaqYnlDDWfq
	apz9cZV8syN3n3+/yVntTtl8He+xE6O5pqNgUStipioLsOSAIN0LZBDXh8nhuABEfBVDz/SlnQ1
	zRPhhdrsvAvcrj3oddx6QqBZYgqe68sDS52v7rkPzmsj1rKByFI/wRit3Tn7mfDG+0mDsYBivrB
	ojI19AWZeOOO1ANHKS05g64E3b7B7EXqWvvKnTDNnz0yp17KPHjhUuRoe06gXp2mCAihLrwqV+n
	mowGfQFrbgy1DDWGsTIXzaxV5EDrT3G53RpoRcaLMSKV6nD+BpQhQRrILp+9xndu3reTmro0p1k
	wrmtyw54mqxkmRnYoWhs++azf8ljUhuqKw15rTXuBuufFUJD3Df6UrT+kWj5oQYGmwo6rPn+UEh
	VeqvJEe1SdIRwMwh1AVKLGLWZWmpZOxJPVpk0yd4zy+YGUiRNcmZBglYv2At5GXJLa70mkxFIIv
	FNibaSBlvZvZRBjghnNhTTXiCVzn1gevGpmBsfQgCTF8J3QeEQr2j06DttKX+mPSZRwv5GKu8U/
	N4VRAiORmo4mlu9vJGr1L5Pw0zVvn0sSHTEHL7vq8exv6Zunxst7KJ1LUegB3SUKdNCSeiCL9kq
	C1Btqra6JbptbB/XYC/nsB4k865mXykEC7PX6bN7YK9zo0AcHt8MDG
X-Received: by 2002:a05:6512:31c8:b0:5c3:3ec5:8edf with SMTP id 2adb3069b0e04-5c33ec5910dmr4202843e87.56.1796052123758;
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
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
Subject: Re: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
Date: Mon, 30 Nov 2026 17:21:57 +0200
Message-ID: <20261130152157.1120287-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:55 +0100, David Heidelberg wrote:
> Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
> disabled until a board configures its actuator.

Works with this node enabled on a Lenovo S5 Pro (ERM motor).

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
