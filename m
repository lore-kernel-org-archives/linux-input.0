Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150702;
	b=eWwyhdtHZAlnndAoSaDFpvudjAhEyZDbKg8MKYleZdP/vDc1V78r2vH3IQcy+VJgDq7s
	 cZZpFQjbHJ2O+X2mqrYSXyaDsA+lMzgblP8pOAWhidZiKdhSHNrBNQduiig6AYb7O35+U
	 kTFHdZ2UVOkiq7VDlcZ+P4jqh1Jdo3CCTBNuqofQXsj9UndEfv6yFtcbakJ4RK4b3se4j
	 beJP5YVpcVtco7MQC91JWGbuWj5zd29sBXekWsTDcBpM/URR0uw3caq28IFhtztMnj/CB
	 q32zABgLGIZa8iIqv9h+5z+97Gs6mwUQ+JrFVFNigamyXeLYWOBDnK/tjuLNNrTXVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc:
	 X-Developer-Signature:X-Developer-Key;
	bh=uwNYhMnmSC+n8TgGHDr2hd7S+YCMZv3+N46AN3fLAjM=;
	b=y+jQwPWeS3qFMzuJ0F8x5eSPpFV1zU0wjwvGxukzsgM0tcdpHAraz32WDmxc0FFckEdj
	 ljLsePakmL3srrl2r7frlHY0IiHUKMSZHV9Bfuwfid0dTre8WWMSXay49wTfd5gTHPUoo
	 q+zXEHoSqMFgwHgf3a5/E5AsWOx+MkkSTMqqT9jDO5DoRM5Qtras8aIceP48K/lazFqoM
	 zpc6CZO1VyGJSOYbaCbonraoFMo7MIGn6etdJ962HvGBuE8omL4stvBQp9lofYTcfBT6f
	 90YzLSIW7+vRK2QUZ+tmJiVvC943A7uck9qUuNm7piOG0WWpqYO/DyMR6c7aFWVKVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP+aptb1;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C1A606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 08:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP+aptb1
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00573377eso15210081fa.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 00:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150700; x=1797755500; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uwNYhMnmSC+n8TgGHDr2hd7S+YCMZv3+N46AN3fLAjM=;
        b=iP+aptb1fJeAOyOU1X4hvIoBdeOe1ShjKCFMch9G7Z15+gogyQktQxB3ATAkRntwjh
         O/hKQlgASvbChhHLJTPkN/qQgoOr4++NVUfUrUJb3bMqmD64M5FtrGB0Co8ZhEcnG3HY
         Ty2KsCFC/7DkyHkUzfD8OsgFTgEIJMUqXUsFY+gYc403F7sSHLe+Ghx2h5X35kjlREt5
         N1hosdAmqvQElY4IKkP7ieXPSSLZN/p59jeqQAaERB1+Fk8oa0jYNBSadJHC6XAj9rzT
         2a/VO9gsDdShZAHUbbrPQVqlFzHzsqdTb2FEvozqbYfi7Of0ZcrpwoPhcFxolIsFpAxL
         LIyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150700; x=1797755500;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwNYhMnmSC+n8TgGHDr2hd7S+YCMZv3+N46AN3fLAjM=;
        b=JScWquhdFOQ0a07ATEEhgjh6KVJiO+ouaVqA45gv5LWkGFsqXjICSf6SeR5DBnJ1G8
         mgImQP7oTVPqzzRXSRDpq9T8fBgXxIhTTC5v3YoZkKBRky6ZX7z6Y9db8gpQWbWRc/kv
         HaPIGRIuqsJcamyRhKJEoYtD9E4eKV7cyRiZSXYdjUjHuAp7ys1/2giDzTlSWm2mD9P7
         GUYyl5dDQ074E/+bRk8on5wDQYMcL0ywAHgl0TjJA57Vg7ghyyvo/8M7mYgwigWkBfIV
         BBYzXv7rGsGbN/j7sgGkoTaM6WRmdb75ArSULBKdwBWb7beKHNChJrN8r0Y49FSIE3x7
         xe+A==
X-Forwarded-Encrypted: i=1; AL+hErE+0H1lBiSzmxnbf+TqSvAyrBB6vAMR1eS4M5nTEqrAqX45m26TdSm/Ke2GrB0ziGnpuef/CfDXQ6K8yQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHz3O0v/WamrCFb06Bqk7zvQZ6XXJSYPUH3jaSEcs8P+FbMPbQw
	VGbiXywjVWBEQ3KJZJ3c2wQ3fx24uNkuiNUpYRj0s2gHvLqsxPjGqN04
X-Gm-Gg: AZFdTZfOTuOClV96B5xb0Yv4Kjcgo5cXzAzHL2Un/8waLv1WOucUqdN3lLCyqEP6wGu
	6xBc0rRphv+ZQM3ylCDRJot97vC06LCIotg91jRdmCki7ghscsVYfojXk6DvcDm7uwsMNTzScaO
	CHJG680/jl7K00X7z+U4OQYdqKgruR3Uuo4QeK/KJiSEjnLJ+5yikzVsdgusHVvjQRATtjqslo4
	S+XKk96o5Ij8oH3eqTwamZAnitwUqa70J9kxgIfdKpM15xBc7wYTBKV8hbgtmEodaRNXeKL2Zen
	TkJxS5RUWbaExUcWgqAJHBvUZzrjcU4CeQLCmMR2MRXhPSs5YZS8XenmChHW3TDoby0oHXhJOI6
	vI/oNmCHLZybnbYeBC2pEDO319N4P3z5TO6+Il2JwYhpNv6y+vW3E+dZ3Uz7lo87varzAXaD4/5
	rv715O5iPXoyNC9WF98KrC90lUABVrzBoAHc2trkLsfknZxq9V9cWtbkc18evK5Cv7P/q6KsKhh
	hSE2OYIeqW3jboEgAG7ZiAXSWfQ6RsNBjhuHJz0lnvvLx39OK74LgDSbJySfoByILhQFrXzy7c+
	46UVEyeXLqjFeKVGaJI5+TNqOjnELTZoHd9nMswaCJUly+oiqhBiIs0=
X-Received: by 2002:a05:651c:1443:b0:3b0:2b32:1c89 with SMTP id 38308e7fff4ca-3b453baf26amr7724801fa.0.1797150699746;
        Sun, 13 Dec 2026 00:31:39 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf95d6sm2287571fa.13.2026.12.13.00.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:31:39 -0800 (PST)
Message-ID: <71b4ecf598ed618dadd2921a54d459d3a99ed2be.1797149811.git.filipp.dunsky@gmail.com>
In-Reply-To: <cover.1797149811.git.filipp.dunsky@gmail.com>
References: <cover.1797149811.git.filipp.dunsky@gmail.com>
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Sun, 13 Dec 2026 11:16:12 +0300
Subject: [PATCH 2/2] Input: sx8654 - release a pending touch on close
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: =?utf-8?q?S=C3=A9bastien_Szymanski?= <sebastien.szymanski@armadeus.com>,
    linux-input@vger.kernel.org
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150639; l=1523;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=OPJRdWiWQf/KHZ8vSPDoETI8dOG3JrqE+pudaOlipVc=;
 b=VTmS+lgaT/J1+J4nTUEjxJFxZL34Mb5jrHhwM6gWxnbO7YZswm5rEabIkviRm1yb9asWgkphA
 i7hHctaASZTCg2Q+g0pQ9yA7uLUyGZniznSSS3KLGsoCHOhVkV0E/ZE
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Closing the last input handle while the pen is down disables the
interrupt and cancels the SX8650 pen-up timer. If the pen is lifted
while the device is closed, BTN_TOUCH stays set in the input core.

On reopening the device, the input core filters the next press as
a duplicate. If the coordinates have not changed either, the first
event the application sees can be a release.

Report a release after stopping both event sources and before sending
the manual mode command, so even a failed transfer clears the key.
The input core filters the release when the key was already up.

OpenAI Codex assisted with the change and testing.

Fixes: 902cb3afab8d ("Input: add support for Semtech SX8654 I2C touchscreen controller")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/input/touchscreen/sx8654.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index d95c4ea0b19265d4f6afb1e679cf859c033113e3..e4949a7e74277134b2f193ced7bff7d3a61caf58 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -294,6 +294,9 @@ static void sx8654_close(struct input_dev *dev)
 	if (!sx8654->data->has_irq_penrelease)
 		timer_delete_sync(&sx8654->timer);
 
+	/* A release while the device is closed will not reach the input core. */
+	sx865x_penrelease(sx8654);
+
 	/* enable manual mode mode */
 	error = i2c_smbus_write_byte(client, sx8654->data->cmd_manual);
 	if (error) {
