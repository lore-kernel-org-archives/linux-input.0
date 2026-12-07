Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646917;
	b=cL6QjKrCFdy265piCgs8xARX/l+mJtfcQjvjCtVxnujoUZX5FRf9zGsfun47IMGKDasw
	 zbuC3RbJJhYgMImqtp7teTA7V7ug4ki2x3C3q/8eNcjP+fyfWkYLEgWdMptGeR9/zjlnn
	 6KmTaVXpw8AmfWzGXK9EPC4MiT/AdfQ+XDUXJatKYI78WTbXD9joDcTMUNvOBxO4KheqR
	 Gm09uq3Yo82bu9k58COm5FNfNV6H7MAjYGBxT9DUfOSmUV3Wgqb6Lj3tX1uxKCtpPl6O2
	 1LrmSBJAfw+TmKnw+fJcblj7ZLNWBay/C4aJTqh7UP3RkleeWo7wqPCUoz5Ca6ozlbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646917;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=60lYHJ/jatqP6G+/giLsfPO7aEeRWYU6v80Fr7vhA2M=;
	b=mfS8JHrz7/Db43fUbWl8sZr9VsxObz7u3cAE1UQGDbXveLitxF1yJcaw6mc4S5ydPsgM
	 cMIVv3kvPu11CZD3BomD9jc9paUCK7VSg+Tct8CynXbiAvXpBqVqqcxLiKd3NzOnJh5zZ
	 6CMmtu89YjBK4zNiMNIJVNt4dzungILYxVjNKc+OMc9Peaebp6923f/Gz11dRAuIbqb33
	 NTO1dYmV61UuIThwnZU3svNVmn2Rm5wlr0Zb9syExn6oQ/J4Ki0iM/3I6NfVOIj6nREIl
	 MxRsrMcDk+kACfcEh2cVB4pSVhOMV7F43jLfajmYOuAnZ1dPKCj9sqR8D3azcgKJ49g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVd+c7J4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C42E606A689;
	Mon,  7 Dec 2026 12:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVd+c7J4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646916;
	b=xiNyDj+y+JplIvKkOdSD8g+Ifn6gk4WoEpZU9zUgPuSVNW9oFRxfG/JhK6D5tGQISkIm
	 T7JrHWV/ujp6jDsYSsGJAzJmZBrk2JJvogyiVFpMTBzrwb4wGhFiMWc1R6roXDik0zMzh
	 yGiRTaypJvEVQFAXOYdqg1zoZQXMYNL3VdxvpYby/7g/7VnvNyoKuHHnBOL4HgQ1zJjz0
	 +hhqWsd74XY0dRyEzPMNRk467A1MCtw29gjWMs72nSIhKy67Wp05K+auJza5ORDkqscVW
	 NhfMgAb2ZOUL5gebQSJMRCqVX228v6CxJO4V1n0O+YeYooiDq8Yfwpd+BmTNe7lE2Vw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646916;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=60lYHJ/jatqP6G+/giLsfPO7aEeRWYU6v80Fr7vhA2M=;
	b=UXbtRhCPgNCR3I0xomZyw6mKWgc+3fYtYunde+F1wsHHDpsgEL82zUcw+zUsGPXDTrO2
	 l4JCEElaxlwJ6PWDnQls39hPkWGBzLFXZgIloD448KFw3PTgFbD2bE8OeIJXSPSrtPnHI
	 csXGt3iwZqn8QSwoHthB12qrfqVlaugSkpsiy3Oa5QMSkd9tmthAtRh2xjABWelXImeXQ
	 gQTv1rU59trc1NV93/HrQw/YrP5oVEyJHKEVijwIhVJ8eC+ENf+jE2CxBJYfNoKqF+jYV
	 8yvLH3xc0kSB8bcSLJjJgW2RY8sbJI8oKcJKcuqhiSAyOXGm9D9OdhXhQMenVGajmMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 070011F00A2B;
	Mon,  7 Dec 2026 12:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646916;
	bh=60lYHJ/jatqP6G+/giLsfPO7aEeRWYU6v80Fr7vhA2M=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=DVd+c7J4CywL4sZ6smZ/2pecCldv5OGrhHf/ebh5+LusJHY95G9xBWTovRXNrIPu0
	 viE3mcNyHQIpCMB/yHEMzDMK/bXprCGSZ8muBTt+rKZjDCA5MBxvBssC1isz1bhNNJ
	 kpVXHKUOcMaY8xcJMh0OfTXciKX9QejU49+lRkLthCFL+X6HJYO9FdB/9gN4jroaKt
	 wFwO1dHZY9kJGRlvCU2lb3ssULtfG78w+Trds5Id8WS5GYRey+X3E5eMSHLyIHFMT/
	 c/0tGlNmfP4v0jshs88ZdmR/4DsD8WdWyc35wzMtDMrn5/IkHINvaAny8hQNuzemYw
	 3L23UFbIjWbSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B55650BE4;
	Mon,  7 Dec 2026 12:35:15 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2] HID: microsoft: disable ff_worker on device removal
Date: Mon, 07 Dec 2026 20:35:14 +0800
Message-ID: <20261207123514.498-1-luob87709@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646914; l=3611;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=FQbJe5/omDLryiO4XNIUOJFzrBxOIJvwycjdJsVceeg=;
 b=hPlrC9Vytm8kiz+dGYuFUdicf9gk/OeuJ45kQmGuh6Q6Iqv+/xBrxqs9ttbOznm9aLYNyGBzH
 GZJ+M9SwD1ND/VhVc3wltiQdGA2jLqguaFbhBpD30ELXq3Kw39RPTbb
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

For Xbox One S and other MS_QUIRK_FF controllers, ms_play_effect()
schedules ms->ff_worker on system_wq to send XB1S force-feedback output
reports via hid_hw_output_report(), referencing ms->hdev and
ms->output_report_dmabuf (both managed by devres on hdev->dev).

However, ms_remove() only calls hid_hw_stop(hdev) and never cancels or
disables ms->ff_worker.  Worse, hid_hw_stop() unregisters the input
device, causing ff-memless (input_ff_flush() -> erase_effect() ->
ml_ff_playback() -> ml_play_effects() -> ms_play_effect()) to
re-schedule ms->ff_worker during teardown.  Once ms_remove() returns,
devres frees ms->output_report_dmabuf and struct ms_data while
ms->ff_worker may still be pending or running, causing a use-after-free
in ms_ff_worker().

Initialize ms->hdev and ms->ff_worker unconditionally in ms_probe(),
split hid_hw_start(hdev, 0) and hid_connect() so the hid_connect()
error path disables ms->ff_worker before hid_hw_stop() tears down the
transport, and call disable_work_sync(&ms->ff_worker) before
hid_hw_stop() in ms_remove().

Tested in QEMU KVM (v7.4-rc4, KASAN + LOCKDEP + DEBUG_OBJECTS_WORK)
with a virtual Bluetooth Xbox One S controller (0005:045E:02FD) via
/dev/uhid: 30 cycles covering UHID_OUTPUT FF report ID 3 delivery and
device destruction with active FF_RUMBLE effects, all passing with 0
KASAN, 0 ODEBUG, and 0 Lockdep warnings.

Fixes: 1cfc77a64b71 ("HID: microsoft: move FF initialization to .input_configured()")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Split hid_hw_start(hdev, 0) and hid_connect() in ms_probe() so
  disable_work_sync(&ms->ff_worker) runs before hid_hw_stop() on error.
- Update Fixes tag to 1cfc77a64b71 ("HID: microsoft: move FF
  initialization to .input_configured()").
- Fix ff-memless flush call chain in the commit message.

 drivers/hid/hid-microsoft.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-microsoft.c b/drivers/hid/hid-microsoft.c
index 226733718c48..69298911c94a 100644
--- a/drivers/hid/hid-microsoft.c
+++ b/drivers/hid/hid-microsoft.c
@@ -334,9 +334,6 @@ static int ms_input_configured(struct hid_device *hdev, struct hid_input *hidinp
 	if (!list_is_first(&hidinput->list, &hdev->inputs))
 		return 0;
 
-	ms->hdev = hdev;
-	INIT_WORK(&ms->ff_worker, ms_ff_worker);
-
 	ms->output_report_dmabuf = devm_kzalloc_obj(&hdev->dev,
 						    struct xb1s_ff_report);
 	if (ms->output_report_dmabuf == NULL)
@@ -357,6 +354,8 @@ static int ms_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		return -ENOMEM;
 
 	ms->quirks = quirks;
+	ms->hdev = hdev;
+	INIT_WORK(&ms->ff_worker, ms_ff_worker);
 
 	hid_set_drvdata(hdev, ms);
 
@@ -372,17 +371,29 @@ static int ms_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		return ret;
 	}
 
-	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT | ((quirks & MS_HIDINPUT) ?
-				HID_CONNECT_HIDINPUT_FORCE : 0));
+	ret = hid_hw_start(hdev, 0);
 	if (ret) {
 		hid_err(hdev, "hw start failed\n");
 		return ret;
 	}
 
+	ret = hid_connect(hdev, HID_CONNECT_DEFAULT | ((quirks & MS_HIDINPUT) ?
+			  HID_CONNECT_HIDINPUT_FORCE : 0));
+	if (ret) {
+		disable_work_sync(&ms->ff_worker);
+		hid_hw_stop(hdev);
+		hid_err(hdev, "hw connect failed\n");
+		return ret;
+	}
+
 	return 0;
 }
+
 static void ms_remove(struct hid_device *hdev)
 {
+	struct ms_data *ms = hid_get_drvdata(hdev);
+
+	disable_work_sync(&ms->ff_worker);
 	hid_hw_stop(hdev);
 }
 
-- 
2.43.0



