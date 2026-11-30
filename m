Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4384606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=fJ9+bJU0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2qB-0000Pz-OS; Mon, 30 Nov 2026 09:58:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY2pv-0000NY-EY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:58:35 -0500
Received: from smtpx.feld.cvut.cz ([147.32.210.153] helo=smtpx.fel.cvut.cz)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY2pr-0002DS-90
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:58:33 -0500
Received: from localhost (unknown [192.168.200.27])
 by smtpx.fel.cvut.cz (Postfix) with ESMTP id 5472522D5D;
 Mon, 30 Nov 2026 15:58:27 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id x8LVRQ7wuim0; Mon, 30 Nov 2026 15:58:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
 s=felmail; t=1796050705;
 bh=Fywki9EUXidBroCZtkJ66fFB4dY0+udp6GVub3JHQFw=;
 h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
 b=fJ9+bJU0PjTDmxeoeeZc7uMHcrcvxiljoV169vrjq5pek9qyLL2qzB0XsA4UyM3rj
 by8LSrhWkyvfL9O3JOCd3SOEJAvj7Yba0+t2MIIh3KSRXy//NOUTSoS8qQp6yWLeMO
 lxXSPkCY3wqoCwa2i4nO8SDoCfM7AqOyJ4nYzz4UH9sgwCQC9P3hIJpI5Zi54sG+8M
 9XdOswTVkdKaXivqEdia4QeSAYKt7HS87gUX8RM9OyDAECFqeNAcGaJm3dRIRo9eC8
 iZTJtkaZGdOP5iRF46u5vFgTAadOMpdkAt76wm3aIjYdcL7hZjvznt+0SwYVBfbnSR
 DjjOJvgCqqmsw==
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz
 [84.242.78.234])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pisa)
 by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 6953822EB8;
 Mon, 30 Nov 2026 15:58:25 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 1/2] hw/net/can/sja1000: fix receive FIFO corruption
Date: Mon, 30 Nov 2026 15:58:24 +0100
User-Agent: KMail/1.9.10
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>,
 Haseeb Ashraf <haseeb.ashraf@siemens.com>,
 Jason Wang <jasowangio@gmail.com>,
 "Philippe =?utf-8?q?Mathieu-Daud=C3=A9?=" <philmd@oss.qualcomm.com>
References: <20261125083350.331457-1-haseebashraf091@gmail.com>
 <20261125110202.471181-1-haseebashraf091@gmail.com>
 <20261125110202.471181-2-haseebashraf091@gmail.com>
In-Reply-To: <20261125110202.471181-2-haseebashraf091@gmail.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202611301558.24519.pisa@fel.cvut.cz>
Received-SPF: pass client-ip=147.32.210.153; envelope-from=pisa@fel.cvut.cz;
 helo=smtpx.fel.cvut.cz
X-Spam_score_int: -59
X-Spam_score: -6.0
X-Spam_bar: ------
X-Spam_report: (-6.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, NICE_REPLY_A=-1.724,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Haseeb Ashraf,

thanks for the problem catch and correction

On Wednesday 25 of November 2026 12:02:01 Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
>
> Remote frames carry a DLC but no payload.  Do not enqueue payload bytes
> for RTR frames in PeliCAN or BasicCAN mode, since the release operation
> otherwise consumes bytes which were never stored and leaves the FIFO
> misaligned.  Preserve the CAN identifier when decoding a BasicCAN RTR
> frame.
>
> Reset the receive write pointer on both hardware and software reset so
> the byte and frame counts remain consistent.
>
> Fixes: 733210e75465 ("hw/net/can: SJA1000 chip register level emulation for
> QEMU")
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>


> ---
>  hw/net/can/can_sja1000.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/hw/net/can/can_sja1000.c b/hw/net/can/can_sja1000.c
> index 922431effb..23bec3b210 100644
> --- a/hw/net/can/can_sja1000.c
> +++ b/hw/net/can/can_sja1000.c
> @@ -57,6 +57,7 @@ static void can_sja_software_reset(CanSJA1000State *s)
>      s->status_pel  |= 0x34;
>
>      s->rxbuf_start = 0x00;
> +    s->rx_ptr      = 0x00;
>      s->rxmsg_cnt   = 0x00;
>      s->rx_cnt      = 0x00;
>  }
> @@ -69,6 +70,7 @@ void can_sja_hardware_reset(CanSJA1000State *s)
>      s->interrupt_pel = 0x00;
>      s->clock       = 0x00;
>      s->rxbuf_start = 0x00;
> +    s->rx_ptr      = 0x00;
>      s->rxmsg_cnt   = 0x00;
>      s->rx_cnt      = 0x00;
>
> @@ -312,7 +314,7 @@ static void buff2frame_bas(const uint8_t *buff,
> qemu_can_frame *frame) frame->flags = 0;
>      frame->can_id = ((buff[0] << 3) & (0xff << 3)) + ((buff[1] >> 5) &
> 0x07); if (buff[1] & 0x10) { /* RTR */
> -        frame->can_id = QEMU_CAN_RTR_FLAG;
> +        frame->can_id |= QEMU_CAN_RTR_FLAG;
>      }
>      frame->can_dlc = buff[1] & 0x0f;
>
> @@ -345,6 +347,8 @@ static int frame2buff_pel(const qemu_can_frame *frame,
> uint8_t *buff) buff[0] = 0x0f & frame->can_dlc; /* DLC */
>      if (frame->can_id & QEMU_CAN_RTR_FLAG) { /* RTR */
>          buff[0] |= (1 << 6);
> +        /* RTR DLC is the requested length, not payload stored in the
> FIFO. */ +        dlen = 0;
>      }
>      if (frame->can_id & QEMU_CAN_EFF_FLAG) { /* EFF */
>          buff[0] |= (1 << 7);
> @@ -392,6 +396,7 @@ static int frame2buff_bas(const qemu_can_frame *frame,
> uint8_t *buff) buff[1] = extract32(frame->can_id, 0, 3) << 5; /*
> ID.02~ID.00,xxxxx */ if (frame->can_id & QEMU_CAN_RTR_FLAG) { /* RTR */
>          buff[1] |= (1 << 4);
> +        dlen = 0;
>      }
>      buff[1] |= frame->can_dlc & 0x0f;
>      for (i = 0; i < dlen; i++) {
> @@ -610,7 +615,10 @@ void can_sja_mem_write(CanSJA1000State *s, hwaddr
> addr, uint64_t val, }
>
>                  tmp8 = s->rx_buff[(s->rxbuf_start + 1) % SJA_RCV_BUF_LEN];
> -                count = 2 + (tmp8 & 0x0f);
> +                count = 2;
> +                if (!(tmp8 & (1 << 4))) { /* DATA */
> +                    count += tmp8 & 0x0f;
> +                }
>
>                  if (DEBUG_FILTER) {
>                      qemu_log("[cansja]: message released from "


-- 
                Pavel Pisa
    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    social:     https://social.kernel.org/ppisa
    projects:   https://www.openhub.net/accounts/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home

