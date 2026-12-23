Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994588;
	b=bNkfzaGlhRCxAnOyTp+0tWWal1XMT2fA6p1OU/ZkOFBo68dhM6aNiy3pFk/5ZlsE1to6
	 0V+3H7cv35Hb75NNfdeClh1uvabXHkL15vlefiNMnDp4YdhTnH+inQNpKsQLlVkonxwBs
	 XFq63decxXaaPgKhMNp79ob2JjZ3QwbG+Dshhm2Loy/lEDQ/titmLFva5j+77RGhDbmqc
	 8nsqfDkkBQwNxPvsNqqR27I1HEW/+NiN4/th/YfDjamC+CsuFewYVNQkF0az4vvGypWrT
	 Iw900M8T9uJ9DYZMYdv+2BsZzL/VI/4NzXV1TWDA7Sjz2tH8hB52myQakkxNXz/IjgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=y+LP1DzJF1/8LxoG2Ycn9t1siMG4Hj72hU7udVaZPnw=;
	b=JOF25zoKBEkus2wDbrte6LCXRX+4bE9p2dd6q3pgapJCilsvtKprK1pQjw2nfPoSgM2L
	 oFmKZ/jvbETdLWzkgf76PEXYo4ve6TOE28u76HY0KKvqnXLnLDYeDq7RvEQagEQWxxIsp
	 1vrFDd1vplXdou4qy7Cx6e5T2hl4JBopozsJ8CuKE+WFe0M/epPSjZGl3wM1/RftLIDKi
	 qB+a9SizCqk2epHrC+U2X4Gm9lKKCiv1HZgwUga7KZK2YnGB8Ch1L+3SmqyZwn/uFCLVh
	 WoVSN6tbrg2W5+SLUoTBun0R5M1jN79ve2TQ2hGRJ+ZzB5QEdunHiZfF+6LK0pRnOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwrfUQm0;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A0EC7606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 02:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EC7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwrfUQm0
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso2640826eec.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 18:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994587; x=1798599387; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+LP1DzJF1/8LxoG2Ycn9t1siMG4Hj72hU7udVaZPnw=;
        b=GwrfUQm08mnDdJzIsoG9qWk1Ah8/TPMSucexRS6CgHBzgpiHuZoZ+rlB6SnH+RwDpR
         NVwIAnTKoJbjlH/gae4+NBl06tRL1Aov20u2kFHJv2PRm0UZlQ0cmn7qGQeMZVkeQsxc
         TEuQhmQBjWjEAI2Cw+xso0nhe0TiwnUOayesf+f09snVdfnFX77qdUe6QXwKG2iq/Xn4
         w2PKxQrTiDhpDK4lDM0dt9cJAmhEvMiCuGqKu9ctG4L1gO9MIjWzxc2vd2K679k+HDQt
         EwQOR2OMlaCSwGSxM+jrPpU2DH32yU8FIqHN49PCCo0BuaIng44jHVR3LspOB7vzlfNe
         RitA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994587; x=1798599387;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y+LP1DzJF1/8LxoG2Ycn9t1siMG4Hj72hU7udVaZPnw=;
        b=g/DRuZ2hGUQuGUrsIOtT6m53ehU+1wd4yOIAXo/e7xyCSZIcVkFdLRgwsKEtjyIhE4
         Xjch+PAfjeUDEasDY91IFrq4K0pv079Ruw2G0nbaRQJItUJ/HPMODY7z/2WEZ+/3A/Gj
         +Vhib5ByvJWO9y9rpM6hxZHBXgocXs3gAFg1biZxvknOr3GpkvCZyVLs12BRm22XLXCX
         W3gQAAOek48ahwOr4Qwf6grrIYT3PEkQcpwEU3AVXSol9IsVttVWs07Eo7HXkWOwo5u0
         7FOk9YV3JFDGYWgYjb05bkL7ttKhrTeBJRIuz0BpfZd83iV0cNI0zF6PJvyA2UwsPScB
         lEkA==
X-Forwarded-Encrypted: i=1; AL+hErGawhRK43iubwmpUB8mpQA5iPOhC0HIEQ3SX/NS5Kr1tBJFmQcbtyMOYE/PyQ9mxZYrOLvJDWXKcFSBlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEy5kMQHKenTMz1xcfuLpQAc+O1YssPSU3Y6x6XOsM8+h0MAjDA
	7Z+LZm+P7cKYtfUt7boH3aoBHxBq8Mzi1RuLt7RCsVYNu5N/TkHHhdlu
X-Gm-Gg: AZFdTZeBdaFxHsV0owdxyE0tApd+31iTrK/X5fMEo1H4DbzEDcnmsMm3INWSx3vCMtC
	w7DeNGQ2XO793MDjdGlM+nwkWAJUY4EuwMA4E97MPySqpaEo1hp+eMuZkrbtF+lDA717KE+vqdj
	xtjG7Jojh/DbB61Q15JSguHJMZejGSLIVo0/L7ER/9zdu9vBmA7Kip0yGlruhcEALZk3gykIHBe
	rRYMgx/BgUNk1uoe0M9AgNKOzpHiQHCU2te5H8vhX7qwM5y2kg33OXMXWksmrUUWggWk2cnOPVO
	gzc9yL6icKnF8zHQV4S5h0XlFkEvB1GHaEOPkQeUFhncXC6zG6l4zgRMI7/LuiYdCnFbQI5541H
	mTf9M+y+jXGD6sU277XQ0xL/QepDS12GgH9Ffhumn39F/N4dOXLK5mZ6d2AJTh24VxkuIarjJRI
	dMpWzyPZlArIQ7iTuhmJZo/HFF8rCtwWV3agmWOKOaPxOia3YjSCqB808gU36Fk5iVM8IfEglKE
	PERvFrz/SYGBFIWAZ/omLa8BTmMkCrmGv2nVc21mKxKJ+qxq0C5JW0oekjIL3lZlhHijy8trz76
	WBp3NUg/jihsZt7rWCf8iSs9BtrQTQT3AunhtSIQG66xgIAbp7ptQec1qcpH6nT4SoSvHuSr98e
	Xy1JA49Dz6Yka/Ac=
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr5386280eec.12.1797994586568;
        Tue, 22 Dec 2026 18:56:26 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm40300256eec.13.2026.12.22.18.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:56:25 -0800 (PST)
Date: Tue, 22 Dec 2026 18:56:25 -0800
Message-ID: <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com> <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Dec 22, 2026 at 02:37:26AM +0200, naor livne wrote:
> F01 defaults on the T490 (LEN205b, TM3471-010, fw id 2867793):
>
>   rmi4_f01 rmi4-00.fn01: F01 defaults: ctrl0=0x80 adj_doze=1
> adj_holdoff=1 doze_interval=3 wakeup_threshold=25 doze_holdoff=0
>
> and with the override:
>
>   rmi4_f01 rmi4-00.fn01: Overrode F01 doze_interval=6
>
> Short answer: doze_interval=6 looks like it fixes it, but only one run
> compares it directly with the default, so treat this as a strong
> indication, not proof.
...
> The direction of the fix surprised me. If doze_interval is in units of
> 10 ms, as rmi_f01.c says, 6 means the pad checks for a finger every
> 60 ms instead of every 30 ms while dozing. I'd have expected a longer
> interval to miss more short taps, not fewer. Maybe the firmware reads
> this register differently or I misunderstood something, but I can't
> tell from here.

Thanks for running the test and capturing the defaults. Both
doze_interval=3 and doze_holdoff=0 match what was reported on LEN2073.

I double-checked rmi_f01.c and it matches the RMI4 F01 register layout
and units, with doze_interval in 10 ms units followed by
wakeup_threshold and doze_holdoff in 100 ms units. That rules out a
driver offset bug and points to a TM3471 firmware quirk, especially
since doze_interval=6 gave PS/2-like 57-91 ms taps.

Could you please try doze_interval=1 and doze_interval=10 or 20 with the
module you already built? That should tell us whether the firmware
interprets this register differently or whether 3 specifically
misbehaves. If those are inconclusive, we can test a non-zero
doze_holdoff next since it defaults to 0.

Thanks.

-- 
Dmitry
