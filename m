Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480F2606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SVq0RhVM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLev-0006zH-HB; Tue, 01 Dec 2026 06:04:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYLdH-0006sH-55
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:02:48 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYLdD-0008Pv-Ny
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:02:45 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so6756128f8f.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:02:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122962; cv=none;
 d=google.com; s=arc-20260327;
 b=F/4IOM8lyJmR+gCvPV+6j07A7hyNNX9bHStbA3Tmws4LSHfrFnX0cSKoAGdJLUZdzz
 Q5ZJDlWItC7xpYLVDENkf+YZopr/oFzobYZcCebdP4xKgvsTFnnXPWtc/RUmzShQ9CFX
 H3IWzvx7UAiQn/GDJhYCUbuASQqqAIy8ajAvvu+irsCsijZ5NERdywCdyTKaiMxF8isD
 RZ95+bGaLguaRpzHhrBGR+XmHitAWDpTsr90wdtQDP/wKTCHHMbi24cB6YobTpGyDWLw
 CdKWChWXWajNnGrZ8T+DftK2B5wX97dK2/tpDJYdXVydErm81V4eia5EmHk9tQLFCKAR
 qEgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7V4hSxjr7xPPlCmoB35SEzjo45IDrORT+EDmxMZjSEI=;
 fh=fKqQta+Vd50eTdZdK6TmdpgZL6WwFVJneZZQECtpbyQ=;
 b=rJJEbLtt5WoxCl/TP+cEMrUS18lqOAcPb2ZLxwac3YRdwzgt/rLD7aH7RjhX1C/pNH
 XzXJGog0xa4Be8xZsSLm07coAsmuCN09Ad1S3kkWbJMiu9bF+C73Uumj2fNi1QXSBTnS
 uWtSx6gaXimboGsicGKfGz8vGY5i5wfAsMnGAnUBprnK0T4Zr397gzUKucYm2ckiLWIO
 mFOafKx8S1ZQN6NCjRUCzcqBAtBfackp3LDWGvRvICJOQDr+ONtD95tkbiP2Lw+/0ag2
 cfIb2QwJ6v39lwc1KFE62c9E2TDGx9gygxJ7UKudeIaEKozZ2jGxdq8kPOOmUI1OWccI
 kbeA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796122962; x=1796727762; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7V4hSxjr7xPPlCmoB35SEzjo45IDrORT+EDmxMZjSEI=;
 b=SVq0RhVMIH5cqUjE9VUckRQPHW2LCvykq9i52UMI7/Fur0ydndaTfHoQ+iRKsPwyRa
 ZM02P+GpufOBrYtFEeJemxxtt2s+KvvlbVaUMrnvrJg7bzutzbgjfwS6zXvju+oYHrDN
 eGWMtFrIVtADHpkBwWsTVU/ypEfwH2312a/HjVPY85fS+VQK1vV1bE5XVHJFlbmgWH1R
 w0yaMtYubxqPeNqjUCD3MahWRxjkKv0N/Om1wogPxZLTpIvoqd7qNm0/LzQS9JSpDugX
 G3A2TXAij8M0Rq4J+IoKzE6zT7bB8KauA//3SSom46ubW1BrcoClNUppvV8KcE9zKdKn
 Nurw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122962; x=1796727762;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7V4hSxjr7xPPlCmoB35SEzjo45IDrORT+EDmxMZjSEI=;
 b=cW+RElCUY1uQNa6IXeQ2R3UPk5qn180/6d30ofxOXbSBVrpDuLcW8khW2YJHdSeLlc
 CqkDkH9VplX+kOi2hWyrsLI0s8Zv2T68rGFu6MyJtUjm1aNYnB3kqQFUAuuHFjIcCklr
 AzR8bkWLhV4BbzHoNpm1aXbz+2nUy/CvoTiR9qORDD9u3yNHhH32XmMCTQr+c/2AONkp
 NqbItd96N7w43cC0qQkWhn5V/5mF4lY5hhBN1N1Pz8H78IzBFy7Z/uQQKXTXfdGmqnlI
 VEJs7Pb47Er4GWr3nTAPUWCuTknGUby+etDi6lVuXXjBUQlmTAUKJKTPQ1x3zWyd8Zhr
 XlFQ==
X-Gm-Message-State: APuU4Z/Tp71P5isWZ2eQil6X/KK/49MdYMt0p0x5GWG2kF0lMl+Fs6HA
 +mLY2TRSj6zpe7tsqTNrQUzixe0FDyeXVLaObnhwkqZkipSOAV7sqrpViggcbi3TYIL93ICOrA+
 fTOjyvrYq83CXCmTMmagrABKltH+PiprachTPlxRlPw==
X-Gm-Gg: AZFdTZe3n0tGpvijQ2vCp0ozV+U9flu/Z/MqRudPTAvVAQfc+ACuBWyMifFtv6HDWnj
 RMDe9w+cI59Ge7wabtd/1C2oFbtO//zbTxyjRrX23uBQpeb2UH3rbnSjfcFLOrK3eeRkolpU697
 vRHjoA23mkHvZoaJw9Br7j6LBzo92oqGQb3cXpjBhsKJE2L4yQMdetfPi/mIo6OT0bNQF5AmrmH
 dEVBvDmWr/OQUikdYEzm2CjJtGRkSnQ1BGkeA/8ioXC0k9K+r8LN+2fyvyuNj0H92VgTezj23qV
 G182oPU3vU24+FucHwuAC7Q+BkJ+ijO7jTtaWM94tDFR+33JL40shleJ12Se8LTxpBQ9z1vidkz
 8JLXUPUi915XOZu91FFYTx1b4j3AxqLynAFa2j6G8jt3QEGyo3miHecj8jDAXquj1TjNHb6haOY
 Ka5GuCD9Ghl0zZq3QmgWgJ39GNwcODlQytdXbL2SC6Qmhs/RWR/8w6eg8B3wTDEce407rTLYYSb
 intVVC2Cc1ivf1eZufNtg==
X-Received: by 2002:a05:6000:4312:b0:4a7:2673:ad2e with SMTP id
 ffacd0b85a97d-4abacfea57emr75058485f8f.1.1796122961834; Tue, 01 Dec 2026
 03:02:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
 <fa3f85c9-376a-4677-8755-5f846e5ad84a@oss.qualcomm.com>
 <CAAjaMXYrd17HC5k5hayWRhynAT7Neq-RpeCpFFry4v2OBjjxYA@mail.gmail.com>
 <47d32d01-1d6a-4838-aa46-4acd578b569a@oss.qualcomm.com>
In-Reply-To: <47d32d01-1d6a-4838-aa46-4acd578b569a@oss.qualcomm.com>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Tue, 1 Dec 2026 13:02:15 +0200
X-Gm-Features: Aa3M54rr_eoanWXOMNOJNojs26HoWHqiX9CnF2gvgFg3jwE2sAcobPmzK6WTe-M
Message-ID: <CAAjaMXaSrUcgqFgbKWp1WT4LDJqktqPLt5pp_k6B6MZ7zAbd7g@mail.gmail.com>
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 12:52=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 1/12/26 06:35, Manos Pitsidianakis wrote:
> > On Mon, Nov 30, 2026 at 7:24=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
> > <philmd@oss.qualcomm.com> wrote:
> >>
> >> On 30/11/26 14:07, Manos Pitsidianakis wrote:
> >>> VIRTIO spec says:
> >>>
> >>>      VIRTIO_CONSOLE_PORT_NAME (7)
> >>>
> >>>         Sent by the device to give a tag to the port. This control co=
mmand is immediately followed by the UTF-8 name of the port for identificat=
ion within the guest (without a NUL terminator).
> >>>
> >>>     -  Section 5.3.6.2 Multiport Device Operation
> >>>
> >>
> >> I adapted style as:
> >>
> >>       hw/virtio/virtio-console: skip NUL terminator in port name
> >>
> >>       VIRTIO spec says:
> >>
> >>          VIRTIO_CONSOLE_PORT_NAME (7)
> >>
> >>             Sent by the device to give a tag to the port. This control
> >>             command is immediately followed by the UTF-8 name of the
> >>             port for identification within the guest (without a NUL
> >>             terminator).
> >>
> >>         -  Section 5.3.6.2 Multiport Device Operation
> >>
> >> but then I wondered about guest drivers already running and
> >> being migrated, would that confuse them?
>
> What about the migration question?

Oh yeah sorry. This event is only sent once, for the sake of the guest
associating an identifier to a port. It cannot be used or requested
again so there won't be any possibility for mismatch. Because the VM
cannot get the name of an existing port after a migration and "see"
the nul byte missing. But even if it could, Linux kernel already
ignores it anyway.

>
> >> We could confirm
> >> extending tests/qtest/virtio-serial-test.c coverage.
> >>
> >> Fixes: 160600fd137a ("virtio-serial-bus: Add a port 'name' property fo=
r
> >> port discovery in guests")
> >>
> >>> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> >>> ---
> >>>    hw/char/virtio-serial-bus.c | 3 +--
> >>>    1 file changed, 1 insertion(+), 2 deletions(-)
> >>>
> >>> diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.=
c
> >>> index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59=
ed840f2f0eb0bd47629 100644
> >>> --- a/hw/char/virtio-serial-bus.c
> >>> +++ b/hw/char/virtio-serial-bus.c
> >>> @@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial=
 *vser,
> >>
> >> Local var to have one single strlen call?
> >>
> >>     size_t name_len =3D strlen(port->name);
> >>
> >>     ...
> >>     buffer_len =3D sizeof(cpkt) + name_len;
> >>
> >>>                virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NA=
ME);
> >>>                virtio_stw_p(vdev, &cpkt.value, 1);
> >>>
> >>> -            buffer_len =3D sizeof(cpkt) + strlen(port->name) + 1;
> >>> +            buffer_len =3D sizeof(cpkt) + strlen(port->name);
> >>>                buffer =3D g_malloc(buffer_len);
> >>>
> >>>                memcpy(buffer, &cpkt, sizeof(cpkt));
> >>>                memcpy(buffer + sizeof(cpkt), port->name, strlen(port-=
>name));
> >>> -            buffer[buffer_len - 1] =3D 0;
> >>
> >> We rather strpadcpy() which makes intent explicit:
> >>
> >>     strpadcpy(buffer + sizeof(cpkt), name_len, port->name, '\0');
> >>
> >>>
> >>>                send_control_msg(vser, buffer, buffer_len);
> >>>                g_free(buffer);
> >>>
> >>> ---
> >>> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> >>> change-id: 20261130-fix-virtio-console-port-name-32be73542009
> >>
> >> Reviewed-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> >
> > Thanks Phil!
> >
> > I purposefully kept the patch diff as small as possible because I just
> > wanted to fix the bug and avoid any bikeshedding on refactoring. It's
> > probably better to shape up the code in a different patch.
>
> OK.

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

