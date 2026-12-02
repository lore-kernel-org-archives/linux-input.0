Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796173710;
	b=gqSIXDmdx3n2hoekovU42cWg3xnSASX89fGhpWb3e2Kdq+f/F0/cJrif3N+TOodLca2A
	 i0prEEDZ+L3DDvHkbcsb6qXKnEoUuAHNVTpXgjw1x+PA2mOF6cXt99MUkeq8uoXrFtK5R
	 Ll3qDCIjujcI3Qw+WfdkiU6Ivyny9yCsC4BGlbFeRPsv3UOZ+mJvDZ8ghu51LMRPwm35a
	 /B8Ty7Omn1XMJKi0K4s+N8JbEH2ezLu0z2hUhfScAyR/7VvbrU5ACg00mYFokQlTPJY8Q
	 j8NUxXzPE4bJ47Aa45HIS55hG+4K44GmaEE0kfPgymm4OiZz9b04q3W5Q6sU+gRvLyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
	b=Y5fUlCibKS58Tkt9sOFIItboJKknJDJ38X45pLzmgoodfSJjOD0VW/BWjGUGV45Aowz5
	 h7KB6qIxDR/DvUazHndx1cWZMEu6UHkO8EdvNlzhSMPGJTOKyjgBgi3RncQdUaF8um/xL
	 udQfVoIN6AJm+jJ9Yw1Fr0+fsCN56iCkGFgnmf7lhPnDMxsMZaDa+o7MMY/axB9C6W5G4
	 60JXxMjAjeNzTWjd9yj6Gc+dAs/w30d50dQIz1N5qsjLHcTSI4Rx0ew7czYQ7m2YFdPXr
	 Yv8Imx4mdKvBHuEHJ61qv2gO8DpGoIIK/S3G2fsUCGjDQp6hSpX9P1kufVlcz8/0eUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0oXKeVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CF9606A31A
	for <linux-input@vger.kernel.org>; Wed,  2 Dec 2026 01:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0oXKeVh
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso10452129e87.3
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 17:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796173709; cv=none;
        d=google.com; s=arc-20260327;
        b=bBCH7QgodRWwbmJLCqUyHm2FzHW6IaLMPR6VsJaxrsQCfMnFF+r6hb+2SKZGFOZWs4
         so9tY7Ydg+763yduQMWqsP4xZy6J3+7gEcTG3jBF7N1QrEVc2vimI70QOV8NjLwuR8wm
         2JGIimv01tAIZY18k+kctu0T5W9J27BhQNJ8CGy9EwIb9mfe+N1aee6ISCb6lbsGdlp4
         kZsXo7IL2f2GphTV6YCE6IRlEhhXoe7BJygRD13WgbDQaBvdvZTHQDl+dhJd9EkCedtT
         zmX/jdqojJxfvek9kt929yuzekmxaszDx9/Akg5ayz17KbO3bOEg0KMKXyhnxL7MbmUP
         b1Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        fh=F1EwQLQvDV1yKH3AsbBJi52Gf7HZ539wHWe9D1TCJv4=;
        b=eOpv8WEymCRjycPcRmv8vIbEPbg6RGmRO8ky2ClipEauxAHOn+kWNLBA4DGlwVC2hH
         qEkCWauyG+twr/MAdsXfJaG49X5JiS4QRrUHetKgIQaHLSfTs/LFEQUSz60z8vEs/KKN
         Q3bhhUt1qQsEoCu/OusHxbY/GeqCHPSG3gGEfllHXQ5npGrR0t+pSm+dSV1OahJCntZm
         CmeFV1K1ULkbrwFiyilBDwjY1pv7PKcpV2ABoIQZvqrN0h2/Fso51CYgMWAbc4ZJHZkm
         Gor9alx7st2HxUvCIhjUbt9AnYzDlMIL9ciudKhs2VgYHMiRp+8AnNNN6rsIJDoc1tB0
         TOTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796173709; x=1796778509; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        b=X0oXKeVhaKkH5Zay55apYMRsSTWMByqIRx8YOsldYKrhgKDj9mGnBqpkFgBtPbkrHp
         no5WIXjzOiWzf4PGWxU7s7XYuI3O/Bst0MDh3pMJUSjsxnQyzkY/QXnYmGjlUXOVdklJ
         LJ99FLM1wg64QxJ929kP/rXPAul0gZbA8gm2x6g34wTmsoPLQoLXa/vTebNH2oXlHkMJ
         SKiyUnMzJRZCU8ESBT8oaiwJs/NV3LFZPvdKjc2TNj0s8gsJLGkVU1Hf1W6mT+TkbHUr
         mRi6rZmc8m3uuV8OV4R6ndFojgMiIo7/oaInukBl+Qawg7ey/jXHqF9Y3trs3fF5U1RL
         z52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173709; x=1796778509;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        b=BSVBCyiYSJU3GHqYJWx+VEKSIL0behdrfh+aaNVSoLD+rSnX3Dhqj6nYNQjO7YjUvx
         KfltC2WYFp3bvDgbdbjAaBTY7QHM2qpcLxW1C3RheZKziNSn9JFTUoj9L7u6Ldn67AYt
         mvdrmdNcMIYSTva+S2hh2Xm8M1I0zXUN+4t0vfqcWC9k5hnCQWZIhe77zbvhitLechZk
         lHKSHC9gKTY/UFFar42hwdkaphY2i9Pgd53JSCZjdUZSpvxk+ZWoKXb/DRvxE95llgDC
         WuU+U91XsbwaPKen0z5CZ6VopsnurlAH9+oogw5JNEZ0Ejqg2a7r6u4rvijtxAOsvWeI
         n4gg==
X-Forwarded-Encrypted: i=1; AL+hErHTp1G7ifG+mUrwVsb1e1rjA4Sw3WvkV3mu3ynu+o59N5DxnNSt9/285BwiG8a0z1C+Yn+h6mSeOYLhxw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CEnTK29nFuVm02dWRtLuoVFrBcsPRaUO4V5XTeSBi93HZi6UP
	YHPLytKQuPyeltEKr9Xn5Mg09Yi0WCa6XOZYt2dI64u3OhvlAVFyUGuHzhkVoJhF9C+0jYP0Kv7
	QZMP0mriOtHB5q5yKXbmQ4YBSzQzGyhKKhBY4KW4t
X-Gm-Gg: AZFdTZcOO11iFgK7F33GgfDFoTdksal/t9ZK/qyf9Jbnf/+81uvpvSi86LFEOfx+ilq
	jReAhIIQ7gTPmzGlbonBguOjHXwnCFz18NGlLjBuKMRjWwlJj0R0BV98fsd8KIEByqQLLw1xe9v
	cbzV14d86Sg0TcVgrSTIEIgkxjIlJ7VkUOjIo7FUG0+l4r/F4smjO8vO3oLHiBSSuJ0W9OWa0Nv
	LBUNS4xr8oVkOHKDZuHJJXINmEStlo9p8EbH6wn6w3sqJIC9Ztc5+54gIi2VWug9OZIjWjtq8x3
	jOzYaexHwP46/d+t5eKpD60YmHlSp6f19dZzktSugjanpDz3HHhuuH6/wv9xjufBJBdUfEnN5+l
	ylubk7A8sYOOLQxHm73geLjrG27yh52LtxQmKAdAw8+NCKOZ3fYhHij4hJpOKyQNuORz6odjjGS
	QeJNlWl75AfDju
X-Received: by 2002:a05:6512:3b08:b0:5c1:b29a:1ba3 with SMTP id
 2adb3069b0e04-5c1bc7d5ce5mr15401686e87.29.1796173708287; Tue, 01 Dec 2026
 17:08:28 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com>
 <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
In-Reply-To: <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
From: Siarhei Vishniakou <svv@google.com>
Date: Tue, 1 Dec 2026 17:08:12 -0800
X-Gm-Features: Aa3M54oNc8hwt7LJ0w_jH9DKfPo31acsSgvtdweM9ZbZ_P_NUL6-XY0IfPp97RU
Message-ID: <CAKF84v2wFtMh_rDDkXWnoMhRGm4pqXwM98yaTndo9mHgNwph2Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
To: Jason Gerecke <killertofu@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Probably nit-picking but It might make sense to explicitly state that
> the physical ranges [0, 360) and [-180, 180) only apply for hardware
> without a restricted angular range to better dovetail with the next
> statement.
>

Thanks Jason! I agree that the wording is currently vague (and
borderline contradictory).
I will revise the docs to make it clear how a device that doesn't
support the full 360-degree range is supposed to declare this in the
driver.

For now, I'm thinking something along the following lines:
If you support the full range:
    - Resolution is optional
    - Set min/max to match the full revolution, and calculate
resolution appropriately (or set to 0).
    - Rotating past max wraps back to min.
If you only support a portion of the range:
    - Resolution is required
    - Set min / max to the supported range and also specify the resolution.

I will send out a v3 with the corrected docs after Peter has provided
feedback to reduce the churn.
