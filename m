Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510043;
	b=sgR+Mbn/PPUH0eFl7ifiD7u2nM3OBY3LIoPrFU1kwXRj8e0+jpNwfSfCGzw7QrqPbpJg
	 BnT6SNXt22XyQMqaPfvdB7fkvMHBbKa8zDYV3QqfP2Vt6w927Y3AsjmUoVGUX3/tVGvlc
	 JoJkZbFcEDdjPkPod89PZiQowMpCS2eLEEIgZKgdk7dB4Z7fTF67vH7Ot0+3JLJrNvJJX
	 2hDUP3tatYOFJqvBfBOhHIedkp1ZKOJc2fz/wwix3yQo6v4xUSaFlB6JswI/em6Kcf2Zs
	 2U5HtA9TfMYm5Rj/QcVcb/TLDGRcbv+HmCxjl5SXJdLH8AKCPugqd1b8e1y2mQGWcbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2JLBjGLK4veQPQim5x3AJpjj90ekhWyFBbHThB+W0IU=;
	b=L668mkyyhxuTbttQtGpPmMatOZxlBEIfXQhHTT8cLL50ykC9zwCKFOPGc4/T21i5Nd0O
	 zNTDg1FRc/s8DyZlt8T80GnZiaCDg5iTfIWxeVfPC8SUkhoqEdUiXonu7ismKduFa0+sR
	 QuAmZLTBBfvPn1Z5WTjQ9MGX8Kn07HY2ZPUzabk9GdtfagnrGmFl17IShw0VmZPds6rZq
	 zEETbm3cZV5s1viA0vopDJY8ayBuACX/yAHrixcxALcecbVjhqpx2PGbrxvja+hv28I06
	 aRFxc4pvhn+HAriiZhekUhlKztwkKSKkS91kqL3JTDqjckixyniCXxzb/AqJ0bM9qWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7F8Ttl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B07A606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 02:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7F8Ttl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B5A1F000D9;
	Tue, 29 Dec 2026 02:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510042;
	bh=2JLBjGLK4veQPQim5x3AJpjj90ekhWyFBbHThB+W0IU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n7F8Ttl+wjfWklt7aSQilz4pEgkWzmUsdJ4OoR+U8nncN75NVQn2o7iAbWWs27Q5X
	 w45Pncl95jQrRIjNKZTSnCNzYooMldspRMmWE7oVujNC1votdnPUUFPusRrB7hnJWP
	 H3oYxgDgHmNh5XZ9riZy/VETPaXhSahTFU9eXvpP/092x1s19vOD8EI+H3e+ULlVJD
	 Cs1y+uK/UiZqhEvUHp1s/waoL9OJqPU4SG3JVg6lgtEiBQtZT+f1b5xPdXPfucPeQk
	 Ebv9X2Pp9mX1ckDZLLhFqkpQtmF4n1tIXMoD5AMEniY4LFVjWt34hRXeRJ5LqQrcWj
	 nUHDWJoGp/tQQ==
Message-ID: <sashiko-outbox-291076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] Input: hideep - fix sysfs attribute permissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenao Chen" <huocaijiasuo@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <179850968086.13704.16776901090071404455@gmail.com>
References: <179850968086.13704.16776901090071404455@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 02:07:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: hideep: missing Fixes trailer for sysfs permission bug
  fix
--

commit d3fbc0842d145b949bc59b5125e92e7227b5262d
Author: Zhenao Chen <huocaijiasuo@gmail.com>

> Input: hideep - fix sysfs attribute permissions
>
> The version and product_id sysfs attributes only provide a show
> callback, but they are declared with mode 0664, so they appear
> writable even though there is no store callback behind them.
> Declare them with mode 0444 to match their read-only nature.
>
> The update_fw attribute only provides a store callback, but it is
> also declared with mode 0664. Declare it with mode 0200 so that it
> is write-only for the owner and not group-writable.
>
> Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>

[Severity: Low]
This fixes the sysfs attribute permissions originally introduced with
the driver.  Should this include:

  Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179850968086.13704.=
16776901090071404455@gmail.com?part=3D1
