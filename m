Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113874;
	b=VSLD/roqOAMsqtr1uQ+VK3D2SanUrc6wd6YJTne/umortArv4EQLCHLggc/GireksnhQ
	 /GAhoavN5NNS1C7hgRbEMUNtF88cU57odmj0tG5ungAU5hSgwjRN7DyQq7Xg3ChD+mt9Y
	 1PBFiQ3PGNeddvnCObXryrmYvgX+kOzYwx0+n8ysbFCmnut2YDOhdb8RqxrKl85S9yi1g
	 wHEHic7u4TJMtK+6ML347EOmK6qRewlbAwphnP3ciZc6XxigAZlJc9RQrprH7KrTEg1w/
	 dcv4IPj9EYEkMppXnHYuufPP77Gpn22fA6u7Kgicd8nd2ZxXLl+us1Rpn8FwlH1z8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Fl0x55ASQzcbw4pCbKzTeA+gfi4LTsQLeSwLvwhJU8=;
	b=khtiu3qtP5+OYmKJaLT4wkMgtEjmGiB2YMTphMI5wQAFNVdZS5p4rWVyVAsZLRd4tdDO
	 Oyuu+prNvDEdyZ0aoW1bR9FvsI7uCSVkeYzrNrEy8z23zT7PK2+QtbMpgFNp3N2Ft7D9R
	 JnDxRAQ+gU3p1VC42qZ5hYi7rjZiAF5+0IFXlRxczZac/Ipcvt4z/5icFy3Z9mZOEKNPT
	 U5QF8Jx3nSAGcxg9sDGC0029J8wtwc0Xfz1rcWlF/qaY5YgnBVeTn/nqLmDFkXXd6naQh
	 HpQyStJf7aKKR1vmOoDUkqm/zC9tt0+wYQq67r6I+ZhfcQY1pXsP80l3rBdLBaT0CQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfasvtP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E52D606A31D;
	Sat, 12 Dec 2026 22:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfasvtP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7C01F01562;
	Sat, 12 Dec 2026 22:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113874;
	bh=/Fl0x55ASQzcbw4pCbKzTeA+gfi4LTsQLeSwLvwhJU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FfasvtP5osVFTieJu46vzsm5wCkmyp6olfJmQ9yGVzYjITEGN+LcGF0F1JNQK4xzx
	 GR7myryQaH9G8CpSj687uUB5rJ5fKS8UwWIUd64mIyIbdt1/sRJR68aSJ28DWmn7Rm
	 4pLSVQqZ9MX9UJMlcXmQuRFTKsK7lSPLMYGyEbGXYMCon2S+yqviu8kNDPFJpg7HMT
	 AQusafkpG0k8k07p4OuhyRSessn+c69/pgb3SsfQWLWH0uVbwokhw0ONuOIxmaQCjb
	 OZCP0CLTFp1iiwufu8rzjLXO5MhV7bdD9a04gZXpFNYZJyPawLe5e2jGcTBIu4nzRE
	 ZWaiEfSMUjOOw==
Message-ID: <sashiko-outbox-266076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/16] HID: ft260: uart: fix serial driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-3-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-3-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:17:53 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] HID: ft260: missing hid_hw_power() runtime PM calls in UART
  paths
- [Medium] HID: ft260: wakeup timer updated before UART config succeeds
- [Medium] HID: ft260: data race on reschedule_work and set_termios vs
  shutdown
- [Medium] HID: ft260: ft260_uart_transmit_chars() defers tty_wakeup()
  until empty
- [Medium] HID: ft260: ft260_uart_write() queues unbounded USB TX on
  system_percpu_wq
- [Medium] HID: ft260: port lock nested under global
  ft260_uart_ports_lock
- [Low] HID: ft260: unsynchronized concurrent accesses to port->icount
--

commit 1e0356f3807e65aafb817dbcaab3909e5eecfc6f
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: uart: fix serial driver

This commit reworks the FT260 UART driver added in the previous commit,
introducing separate I2C and UART TX buffers, XArray-based port tracking,
workqueue-based TX using the tty_port FIFO, power-save wakeup handling,
and unified HID input report length validation.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 9f8ccb75f4faf..6d11873cc11b6 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> -static struct ft260_device *ft260_uart_port_get(unsigned int index)
> +static struct ft260_device *ft260_uart_port_get(int index)
>  {
>  	struct ft260_device *port;
> +	bool removed;
> =20
>  	if (index >=3D UART_COUNT_MAX)
>  		return NULL;
> =20
> -	mutex_lock(&ft260_uart_list_lock);
> -	port =3D ft260_dev_by_index(index);
> -	if (port)
> -		tty_port_get(&port->port);
> -	mutex_unlock(&ft260_uart_list_lock);
> +	mutex_lock(&ft260_uart_ports_lock);
> +	port =3D xa_load(&ft260_uart_ports, index);
> +	if (port) {
> +		mutex_lock(&port->lock);
> +		removed =3D port->removed;
> +		mutex_unlock(&port->lock);
> +		if (removed || !tty_port_get(&port->port))
> +			port =3D NULL;
> +	}
> +	mutex_unlock(&ft260_uart_ports_lock);
> =20
>  	return port;
>  }

[Severity: Medium]
Can nesting port->lock inside the global ft260_uart_ports_lock stall other
FT260 UART ports during slow USB control transfers?

ft260_uart_port_activate() and ft260_uart_change_speed() hold port->lock
across synchronous USB control transfers (5000 ms timeout).  If another
caller looks up that port via ft260_uart_install() or
ft260_uart_proc_show(), it blocks on port->lock while holding
ft260_uart_ports_lock, stalling open() and ft260_uart_port_destroy() on
unrelated FT260 ports.  Checking port->removed after taking the tty_port
reference and releasing ft260_uart_ports_lock (or updating port->removed
under ft260_uart_ports_lock) would avoid this.

[ ... ]

> @@ -1204,64 +1263,59 @@ static void ft260_uart_hangup(struct tty_struct *=
tty)
>  static int ft260_uart_transmit_chars(struct ft260_device *port)
>  {

[ ... ]

> +	while ((len =3D kfifo_out_spinlocked(&port->port.xmit_fifo, rep->data,
> +					   FT260_WR_UART_DATA_MAX,
> +					   &port->xmit_fifo_lock)) > 0) {
>  		rep->report =3D FT260_UART_DATA_REPORT_ID(len);
>  		rep->length =3D len;
> =20
> -		len =3D kfifo_out_locked(xmit, rep->data, len, &port->write_lock);
> -
> -		ret =3D ft260_hid_output_report(hdev, (u8 *)rep, len + sizeof(*rep));
> +		ret =3D ft260_hid_output_report(hdev, (u8 *)rep, len + 2);
>  		if (ret < 0) {
> -			hid_err(hdev, "Failed to start transfer, ret %d\n", ret);
> -			goto tty_out;
> +			/* Nothing sends the rest, and tcdrain() waits */
> +			spin_lock_irqsave(&port->xmit_fifo_lock, flags);
> +			kfifo_reset(&port->port.xmit_fifo);
> +			spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
> +			break;
>  		}
> =20
> -		data_len -=3D len;
>  		port->icount.tx +=3D len;
> -	} while (data_len > 0);
> -
> -	len =3D kfifo_len(xmit);
> -	if ((FIFO_SIZE - len) > TTY_WAKEUP_WATERMARK)
> -		tty_wakeup(tty);
> -
> -	ret =3D 0;
> +	}
> =20
> -tty_out:
> +	tty_wakeup(tty);
>  	tty_kref_put(tty);
> -	return ret;
> +	return ret < 0 ? ret : 0;
>  }

[Severity: Medium]
Does deferring tty_wakeup() until xmit_fifo is completely empty hurt TX
throughput and POLLOUT latency?

With xmit_fifo now PAGE_SIZE (4096 bytes), draining the entire buffer via
sequential synchronous 60-byte USB transfers before calling tty_wakeup()
stalls blocked writers and n_tty_poll() waiters for the full drain time
(over 4 seconds at 9600 baud) and creates stop-and-go bubbles.  Calling
tty_wakeup() inside the loop once buffered bytes drop below a watermark
(such as WAKEUP_CHARS) would let userspace refill the FIFO while transfers
are in progress.

[ ... ]

>  	ret =3D tty_insert_flip_string(&port->port, data, length);
>  	if (ret !=3D length)
> -		hid_err(hdev, "%d char not inserted to flip buffer\n", length - ret);
> +		ft260_dbg("%d char not inserted to flip buf\n", length - ret);
> +
>  	port->icount.rx +=3D ret;

[Severity: Low]
Are accesses to port->icount synchronized against concurrent readers?

port->icount.tx is updated in ft260_uart_transmit_chars() (tx_work) and
port->icount.rx in ft260_uart_receive_chars() (ft260_raw_event()) without
locking, while ft260_uart_get_icount() and ft260_uart_proc_show() read
port->icount unlocked.  This causes a data race and potentially torn
counter reads during active TX or RX traffic.

[ ... ]

> @@ -1271,18 +1325,16 @@ static int ft260_uart_receive_chars(struct ft260_=
device *port,
>  static ssize_t ft260_uart_write(struct tty_struct *tty, const u8 *buf,
> -				 size_t count)
> +				 size_t cnt)
>  {
>  	struct ft260_device *port =3D tty->driver_data;
> -	struct hid_device *hdev =3D port->hdev;
> -	int len, ret;
> +	ssize_t len;
> =20
> -	len =3D kfifo_in_locked(&port->xmit_fifo, buf, count, &port->write_lock=
);
> -	ft260_dbg("count: %zu, len: %d", count, len);
> +	len =3D kfifo_in_spinlocked(&port->port.xmit_fifo, buf, cnt,
> +				  &port->xmit_fifo_lock);
> +	ft260_dbg("count: %zu, len: %zd", cnt, len);
> =20
> -	ret =3D ft260_uart_transmit_chars(port);
> -	if (ret < 0)
> -		hid_dbg(hdev, "Failed to transmit chars: %d\n", ret);
> +	schedule_work(&port->tx_work);
> =20
>  	return len;
>  }

[Severity: Medium]
Should port->tx_work use system_long_wq or a dedicated workqueue instead of
schedule_work()?

ft260_uart_tx_work() loops until xmit_fifo is empty, issuing synchronous
USB interrupt OUT transfers (usbhid_output_report() -> usb_interrupt_msg()
with a 5000 ms timeout) on each 60-byte chunk.  At low baud rates or under
continuous writes, a single work item can occupy a system_percpu_wq worker
for tens of seconds or indefinitely, violating system_percpu_wq's short
flush-time contract.

[ ... ]

> @@ -1346,13 +1429,21 @@ static int ft260_uart_change_speed(struct ft260_d=
evice *port,
>  	if (baud =3D=3D 0 || baud < FT260_UART_CFG_BAUD_MIN || baud > FT260_UAR=
T_CFG_BAUD_MAX) {
>  		struct tty_struct *tty =3D tty_port_tty_get(&port->port);
> =20
> -		hid_err(hdev, "Invalid baud rate %d\n", baud);
> +		hid_err(hdev, "invalid baud rate %d\n", baud);
>  		baud =3D 9600;
>  		if (tty) {
>  			tty_encode_baud_rate(tty, baud, baud);
>  			tty_kref_put(tty);
>  		}
>  	}
> +	if (baud > FT260_UART_EN_PW_SAVE_BAUD)
> +		wakeup_workaraund =3D true;
> +
> +	ft260_uart_wakeup_workaraund_enable(port, wakeup_workaraund);
> +	if (port->reschedule_work)
> +		mod_timer(&port->wakeup_timer, jiffies +
> +			  msecs_to_jiffies(FT260_WAKEUP_NEEDED_AFTER_MS));
> +
>  	put_unaligned_le32(baud, &req.baudrate);

[ ... ]

> @@ -1371,8 +1462,9 @@ static int ft260_uart_change_speed(struct ft260_dev=
ice *port,
> =20
>  	ret =3D ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
>  	if (ret < 0)
> -		hid_err(hdev, "ft260_hid_feature_report_set failed: %d\n", ret);
> +		hid_err(hdev, "failed to change termios: %d\n", ret);
> =20
> +	mutex_unlock(&port->lock);
>  	return ret;
>  }

[Severity: Medium]
Can port->reschedule_work and port->wakeup_timer get out of sync with the
hardware baud rate if ft260_hid_feature_report_set() fails?

ft260_uart_change_speed() updates port->reschedule_work and arms
port->wakeup_timer before sending FT260_SET_UART_CONFIG, and does not roll
them back on error.  If a baud reduction fails while hardware remains above
4800 baud, disabling the wakeup workaround can cause RX data loss after 5
seconds idle.  Updating the workaround state and timer only after
ft260_hid_feature_report_set() succeeds would avoid this;
ft260_uart_set_termios() also discards the error return instead of
restoring old_termios.

[ ... ]

> -static void ft260_uart_shutdown(struct tty_port *tport)
> +static void ft260_uart_port_shutdown(struct tty_port *tport)
>  {
>  	struct ft260_device *port =3D
>  		container_of(tport, struct ft260_device, port);
> =20
> -	port->reschedule_work =3D false;
> +	ft260_uart_wakeup_workaraund_enable(port, false);
>  }

[Severity: Medium]
Can ft260_uart_change_speed() race with ft260_uart_port_shutdown() and
leave port->wakeup_timer armed on a closed or hung-up port?

tty_set_termios() holds only tty->termios_rwsem while tty_port_hangup()
holds port->port.mutex, and ft260_uart_port_shutdown() does not take
port->lock or stop the timer:

CPU0                                  CPU1
tty_set_termios()                     tty_port_hangup()
  ft260_uart_change_speed()             ft260_uart_port_shutdown()
    mutex_lock(&port->lock)               port->reschedule_work =3D false
    port->reschedule_work =3D true
    mod_timer(&port->wakeup_timer, ...) <-- stays armed after shutdown

port->reschedule_work also has a data race across port->lock,
port->port.mutex, softirq (ft260_uart_start_wakeup()), and workqueue
(ft260_uart_wakeup()) contexts.  On normal close, a firing wakeup_timer
can still observe true, queue wakeup_work, and re-arm itself unless
ft260_uart_port_shutdown() also calls timer_delete_sync() and
cancel_work_sync().

[ ... ]

> +	/*
> +	 * The port setting may remain intact after session termination.
> +	 * Then, when reopening the port without configuring the port
> +	 * setting, we need to retrieve the baud rate from the device to
> +	 * reactivate the wakeup workaround if needed.
> +	 */
> +	ret =3D ft260_get_uart_settings(port->hdev, &cfg);
> +	if (ret) {
> +		mutex_unlock(&port->lock);
> +		return ret;
> +	}

[Severity: High]
Does the UART path need hid_hw_power() calls to prevent USB autosuspend
failures?

usbhid sets supports_autosuspend =3D 1, and usbhid_open() drops its runtime
PM reference before returning.  Because none of the UART paths call
hid_hw_power(hdev, PM_HINT_FULLON) (unlike ft260_i2c_xfer() and
ft260_smbus_xfer()), USB autosuspend can trigger after 2 seconds idle,
killing the interrupt IN URB (halting RX) and setting udev->can_submit =3D =
0.
Subsequent control and output reports in ft260_uart_port_activate(),
ft260_uart_change_speed(), ft260_uart_transmit_chars(), and
ft260_uart_wakeup() then fail with -EHOSTUNREACH, and failed TX discards
all queued data via kfifo_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D2
