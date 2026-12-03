Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322916;
	b=glAV+yvnUi9VxTd9DfEdgDtXWpJxEuOZ+uNW68afPdqeAnEzIaAtnczh5slMz9G+DN16
	 /fNM07+BBCsWhvEQywpfaz496t7bw/jwkg5KoGW48UA5LPJB8+3FlfS2+jtON+3kX99g9
	 0dGfnzbAFI2GvyUjoQ8FjL71/8yCsWyc+Hx89ZTQqunv+pRrKMgBrChuZYbjffbgfQLtd
	 0kqTGZdkGlDv2oOgfBfXrP0zHAZiddxVyYTmKe+zg4duInAEKHOVxHZRIhWMT5CRB0w8v
	 /DF1YNZbK/UBwcM5th6Gh44+8syFdA0i8lt+VURgbF6aZbC+7n6n+E5qWjCvQ2Mn7tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
	b=sicsoS0n3zNi2pVYYdoL6sKnS/VYtgeZlgnEPpO9DbCGSaF19Yrb4m503xp5FVCUbrFc
	 WRNA35xsSKj3z5afbrBSYQgUnTXjC6jeU3BG1DYgi6Ln5pWSgPlRIgnPAJaKtIgOo4Wni
	 MsNgg1PUW4dtiR+ejvD0eWnD1I+QKAGSXD3oG7NcWc7Vizr73ejpRSFPYYStRAz6OoRf6
	 0t/FHBmQ4ZUV/P9V3bqUvUVtzYmw8Fzs9Ym8DNHQA8g5QcqxVD6u/R8WpVprhWp/cMWgN
	 MRnAABy2BfFgdaz3VE26us1OPreUFViDbK+5EhCKb82tf6VafxaZh1cFjzpSpbwjPyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pN81JaKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146AF606A32C
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pN81JaKc
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso12301631fa.0
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322914; cv=none;
        d=google.com; s=arc-20260327;
        b=A6FKczL3p5axARQCGsvcHFRWm622fFzsw/lY1p3JqZcTVhlkcsQzPCw6GLEmJX8wBF
         lBQ5Z0U8H9YCsxFp1NFTOMt8l2xhJCMFvTwWaHVTNbdKB8hqQwfPcyvW4LAnIk2+TEKZ
         AYETRlwKGg04QiWwrLG4S5rdBQvn0uSdY61ELkpWxy4RglybGtt3TNeT6gvKLqwqqiP8
         tuVVKOP8tQkqCBulNt99csrqD29DwhUzTjcAiyKc2CSN/tTyIQy7gIZg8Kvv6U2nF3pI
         JsrySlhvsLxA8uXUO122F/umfuqnUKqa6eulsKooqFK13DBTX7OzsxZv/CUjRXmxWS1R
         p4cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        fh=W/Z4rHgJuogPp6AJdsjLWqKbhaWJaxtsRavke9EU83g=;
        b=Iz5dUF4RcGz42Gu0PskPJG6P6wfxifEUoff7SKvCZzyqST8398CddfqQ9UzaOOMSdf
         TdNqYeEHebsw2M0PPZWu41ngYcsyDWozrfzif2SOrq6HDy895tS3xNt81MoUdEPk1vjV
         WjGjscXizfYvnxnj0qLnN1Q/L1xEGQFcxYK8eP9+wB7Uxx7USEFxHGEtpSeMV6dxj6NE
         8cJHEdvZxizawGFtYS7DFlCjoE6MrJS1Fh/TTqtFdtkrT3oAaCB+akUsyzTBCub9DZbU
         /f4WIRpo3i8pAUc5zZi4ptfAQNnvfaeJ6t187YjZKJl1qrdTCLXEytgiOV+a6FiednRu
         bnLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322914; x=1796927714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=pN81JaKcIuKXeAxe0jVxTJ8JAGaeFaN7DlQt+OYf8s1WmNUNQrjdTXjdpn+1LLy3OF
         lNFucuSZHSVAZs/YkENg78EHOlF2xGjZ7V80BL/Z4aj/3UqKxYJ06uOEaX233B8aJSTj
         EINElX7uhIDhIF+hd38Omt4593QrxO1CtFe9AR5qWtgbWB4RIvcW5v3vsxsvNOqxaQmg
         0RFsDiRxwGxQhHH0AK3xQy2SrmNmz4TzBdrKw5kRAEAwDJg8DNnb+4jMv7YWFtHaSVZu
         P1t7OJhSOL4Huvrc9wQH6pKz2lQ6f/IvFzY91FPmb9gy8EgWkXJlLHoBJz1SLiLSNOoW
         fPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322914; x=1796927714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=Rn1+XVflX8uqsQ3aazhixEYFOkmIgLqK28BiuTVNf1pCkvlmaoyjn2xNBHRUf0J6Hy
         zuYTkq7VpKgOWIjlh6ODy+kzmWa4jJFlY89bbn71WX5aS9whj2c2R2j6oZQOxwIDDQtc
         ZqLt0cCXG3BTU411gW3FR7nT+UEumoLlIUNZWCdDuoopEIypNSPJ1jsUbjQtjGejEjBn
         Duu5Foniov00cIzQz4FLUdTccgfmefkCkiOYAEFtpa1F++RSKqOnkWds/HJ3bPfLa5Jq
         IDaFBbJK6TtLpXeNMj6Uhtg61Wo0uhot/IDz6M/E/qTEjRv3UhCXkVH0N/iInudjc8Y8
         itKw==
X-Forwarded-Encrypted: i=1; AL+hErG3HvV2yHdKgiuyxPlyhnKaN8CaSx3tIo6mUrOnlkizMqetsjN6CnQCwMxvM4AEBW22/wvDxqRjoP4WpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NMJ9T3jwNyWQevOu1AZ6kxsTsf6FvPIs2bhGVZYrzI7LCvWdP
	bY3R7ik8DqkMRfkJdcBqxawY+Sio5iHTRJfCd9dD78HlkRUTbiUfyAnFa3SJm0up6PASqdQrAdE
	Th1Cs3/0xmMHMYpCNZsXGzI8cRAZBNV5kOA==
X-Gm-Gg: AZFdTZeMCs1YXz1gQoLhJ6x6wAVarVjErqKan+Fa6N9CoZou9splje66LBml7oaI/Ja
	oCarZnFp2YZLmpb4HFG6vTQ0WQOk3FpxRPp3kIgZUEAd4dKh3OiQH03cxN7jkTR5PX3xiqDfdLU
	YKnsPdcfhzNCBSP8eeqvV+aYTdx0J6jA4TjUQDxdDwb0AzMYyiMD0PrRBl76bw3jyiwfacKhqp5
	atmMByRLqLuJmtdZjJcJNpXU4fNenhxWjmWMTzF3HU5KWyuEVa4nL4gwPgDdp5q/4HNXX4Qwsuh
	7iwgU2KUvgqiQ4gbmdDRfkV00i0IGIBhLutSGPDwjDOg0gbOYrbT/j+pZTMcpL/mWmEem2Ony7J
	4Q/0QRAoo+psha/bAXCVDHtvEu88ynNtPbFF1hghbFgYFsDVppB1Pp474hKR0qEJKUOxafRozm6
	CcnsGsUlLXodAi8IiCB/wAPrn+Vg==
X-Received: by 2002:a05:6512:3f04:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c37988e932mr784130e87.5.1796322914022; Thu, 03 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119134041.16611-1-festevam@gmail.com> <20261121231726.71aa1aba@jic23-hlaptop>
 <CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com> <20261129005010.6379977d@jic23-hlaptop>
In-Reply-To: <20261129005010.6379977d@jic23-hlaptop>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 3 Dec 2026 15:35:00 -0300
X-Gm-Features: Aa3M54qV4dbWWHugSoHGlnql49uy19Y8K8ix-0R2q97zouy9puTPj1fF76xlJ4A
Message-ID: <CAOMZO5BZqPFPStRwC2TpnjKjoj1s-svhr0Uaxh7hh2RiEWGTJQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] dt-bindings: mfd: mxs-lradc: Fix interrupt order
To: Jonathan Cameron <jic23@kernel.org>
Cc: lee@kernel.org, maz@kernel.org, andy@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, crofts@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Sat, Nov 28, 2026 at 9:50=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:

> I'm assuming there will be a v6 given other feedback.

I sent v6 with only the two mfd patches (3/4 and 4/4 on v5).

Patch 3/4 failed to apply against the latest codebase, so I rebased it
against linux-next, and now it applies successfully.
