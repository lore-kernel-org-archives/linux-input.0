Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570774;
	b=VY85Vi1vfuE8omWXqMP0TboxsXrVI58DCiehTyzeEREo7yokV+ZbJTD5DLrr7wgTWAka
	 LfcRFblaTGJlHhFopd4FgW4fqBLv7I1vc+ZI16L1u4HgRhDXfTCP8Z8n4VtVvnwSlUZdC
	 Q4kxWjh7zAltBKkaTWWRs+E1xBOQ1FshvJ2f9GcOJea/hzYT5B//n5oQ2xJO+tH8sxCLT
	 MQpwZJSRdt1nLJn+88iCmCoTfTTNkTeKXf34vbtn0FnXEEP1Jc36UFDBs0ouVSzdBARKr
	 ThfKm74kVvDnnmOBGWOqSE5Nzx9BcxKESPBb/GiSEt3qjcdz+G5P8EXH9IrVKOOOQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=15SGvXte7QyqkLWQtJC8EC3TOCG90M0VH+BTTnyLLAE=;
	b=POHpdV+TUZtwYaz3/GyeZuy1xGKdyD66+7bosTnN5TKd/Gx/fRjCMs0ekFdDt9CQfq5+
	 I+msWzqX3kTvaPiGgSD2XjeOKu1j1qx9NNtQMYqXwofD4mUFrEj10Kp8QpQ+jieXoVOeu
	 iTXs8b+J2cihAEAzjmfa51ESa9sTp/C0xoyeOy9aQKDuM1LHOhZfH2hqn9u4Ki9dNNZiV
	 gv7ijB2qoQNTZHzB+wvsp8L7lmtTHrH7wtHqsZsT09YsrNBvtZFf8Ix/kRmLA6HWndZiN
	 GDRvmn82+yMIFNYqxc/mzcUd+wmMH/dAwONTKjbzDneZtBQSxiOY2Fo3ttav3R1yovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIw27miw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCD7606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 15:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIw27miw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7ED1F0092B;
	Sun,  6 Dec 2026 15:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570774;
	bh=15SGvXte7QyqkLWQtJC8EC3TOCG90M0VH+BTTnyLLAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TIw27miwzPH1fQ23aqxGwqEzt4DWgjhG083Zx3bUENaSkbJHA/wnK5qWOp0WSJvM1
	 gnhltYt0LJ95JeRSv6knFTIDFrm3UJZjgOO1sJRsNnfpGKblLy22+UG1lE9MsPhNxy
	 i4zKvcAlv9931YtT8S+mVdILQovoF4OybU7dMliTjWFRzvII2u4eyqBuKv8CaosK4A
	 EpaCXlO80GFKNQ1V1d119ROL0ykFsG3f2V9FKE7/3e/FKvY06FI3GRCcehdbge3Woj
	 lY/Ie+aegHP68DApjyrtoDsArKeFMrNikHEJEpsI33OyiHVPTNU3uITHQBbZOY7wML
	 YJD46JWaNFi1w==
Message-ID: <sashiko-outbox-252516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] Input: cyapa - protect PIP command state with a
 mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gui-Dong Han" <hanguidong02@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261206150836.1589315-3-hanguidong02@gmail.com>
References: <20261206150836.1589315-1-hanguidong02@gmail.com>
 <20261206150836.1589315-3-hanguidong02@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 15:26:13 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: cyapa: write -ETIMEDOUT conflated with wait timeout
- [Low] Input: cyapa: redundant cmd_issued clear in
  cyapa_i2c_pip_cmd_irq_sync()
--

commit 95e66c57279da8d1eaad356018e06ca54d645bea
Author: Gui-Dong Han <hanguidong02@gmail.com>

Input: cyapa - protect PIP command state with a mutex

This commit replaces the atomic_t cmd_issued counter with a boolean
protected by a new cmd_state_lock mutex shared between command setup,
teardown, and cyapa_pip_irq_cmd_handler().  On IRQ timeout, it rechecks
cmd_issued under cmd_state_lock before falling back to polling.

Link: https://lore.kernel.org/b416221949886cab1f7c27ad2b5831a0@gmail.com

> diff --git a/drivers/input/mouse/cyapa_gen5.c b/drivers/input/mouse/cyapa=
_gen5.c
> index 512db6cd4e855..36152418b90dd 100644
> --- a/drivers/input/mouse/cyapa_gen5.c
> +++ b/drivers/input/mouse/cyapa_gen5.c

[ ... ]

> @@ -541,23 +542,14 @@ static int cyapa_do_i2c_pip_cmd_irq_sync(
>  	struct cyapa_pip_cmd_states *pip =3D &cyapa->cmd_states.pip;
>  	int error;
> =20
> -	/* Wait for interrupt to set ready completion */
> -	init_completion(&pip->cmd_ready);
> -
> -	atomic_inc(&pip->cmd_issued);
>  	error =3D cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
> -	if (error) {
> -		atomic_dec(&pip->cmd_issued);
> -		return (error < 0) ? error : -EIO;
> -	}
> +	if (error)
> +		return error < 0 ? error : -EIO;
> =20
>  	/* Wait for interrupt to indicate command is completed. */
> -	timeout =3D wait_for_completion_timeout(&pip->cmd_ready,
> -				msecs_to_jiffies(timeout));
> -	if (timeout =3D=3D 0) {
> -		atomic_dec(&pip->cmd_issued);
> +	if (!wait_for_completion_timeout(&pip->cmd_ready,
> +					 msecs_to_jiffies(timeout)))
>  		return -ETIMEDOUT;
> -	}
> =20
>  	return 0;
>  }

[ ... ]

> +	scoped_guard(mutex, &pip->cmd_state_lock) {
> +		if (irq_mode && error =3D=3D -ETIMEDOUT) {
> +			if (!pip->cmd_issued) {
> +				error =3D 0;
> +			} else if (resp_data && resp_len &&
> +				   *resp_len !=3D 0 && func) {

[Severity: Medium]
Can this conflate an I2C write timeout with a completion wait timeout?

cyapa_do_i2c_pip_cmd_irq_sync() returns the raw negative errno from
cyapa_i2c_pip_write(), which can be -ETIMEDOUT from i2c_master_send(),
and also returns -ETIMEDOUT when wait_for_completion_timeout() expires.

If a concurrent IRQ clears pip->cmd_issued after a write timeout (for
example, on a reset packet), the !pip->cmd_issued branch turns the
failed write into success and returns stale response data to callers
such as firmware update; otherwise, it falls back to polling.

Distinguishing the write error from the completion wait timeout would
prevent a failed write from being treated as a completed command or
entering the polling fallback.

> +				/*
> +				 * For some old version, there was no interrupt
> +				 * for the command response data, so need to
> +				 * poll here to try to get the response data.
> +				 */
> +				pip->cmd_issued =3D false;
> +				error =3D cyapa_empty_pip_output_data(cyapa,
> +								    resp_data,
> +								    resp_len,
> +								    func);
> +				if (error || *resp_len =3D=3D 0)
> +					error =3D error ? error : -ETIMEDOUT;
> +			}
> +		}
> =20
> -	pip->resp_sort_func =3D NULL;
> -	pip->resp_data =3D NULL;
> -	pip->resp_len =3D NULL;
> -	pip->in_progress_cmd =3D PIP_INVALID_CMD;
> +		pip->cmd_issued =3D false;
> +		pip->resp_sort_func =3D NULL;
> +		pip->resp_data =3D NULL;
> +		pip->resp_len =3D NULL;
> +		pip->in_progress_cmd =3D PIP_INVALID_CMD;
> +	}

[Severity: Low]
Is the pip->cmd_issued =3D false assignment before
cyapa_empty_pip_output_data() redundant?

pip->cmd_state_lock remains held across the call, nothing inside it
reads pip->cmd_issued, and pip->cmd_issued is cleared unconditionally
right after the if block before unlocking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206150836.1589=
315-1-hanguidong02@gmail.com?part=3D2
