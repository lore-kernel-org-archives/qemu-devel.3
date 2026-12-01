Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1509D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09Y+BYt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFTN-0003Dy-UM; Mon, 30 Nov 2026 23:28:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFTL-0003Ci-IF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:28:07 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFTK-0002Rw-5Z
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:28:07 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67990a45e02so11717517d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796099285; cv=none;
 d=google.com; s=arc-20260327;
 b=stuUy4MfSigfLjzDy6DeRR0gffRbZj57oZZNRvik0b7RmTZ+BmWBDBnVMEGt1IPx2g
 Z9gv3uwqLkyD//u/FIYzenNQ5YIE2NHrp/esnv2N0jUaJNpoY2RuHtP6mbL/61B0H1Ab
 3PEm/lI2vI44YFV6pm2QF7QVliN0mKgJvVyyHQdWVTO5g1FFobSgb64ia/zqYw7DeDL+
 k97UWvIj4pykXW40pTWs38QAUVVj+4sXxx3uWme+VzKnXkOPXvSmqlUXz+wCJkUAA7wL
 Ljdq59a1PI44QIrATDwcIjOYuhpCK7tUUFyrgrQCEn4Z8nmJLAiv9C7n4Lzd+Mfcuv4e
 jsCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oDs1FE9089Qd6wr4WzpV2hMn2gmHyXsGgbicGeh/SPw=;
 fh=85pFep1+OEAKKl362QBmp3fTZDyeMSwgrqEBKUd9duA=;
 b=EaCVc2mclT4G4t3ZonNFIjJvq86H2f9Nd1DAtNS4nM3BKFfxy8i8Avbgvu+ob5qMjp
 tPq0H/heWOnVr7fAWglNh/hh01TY4fRcOt5Q0Gu9DppdD3fc5JDLPo2mY5gR2IIbjdLF
 0AfJsiVEzrBKtbCwTXH/FDbOIlRICgnJ19RY13LfSMCwskbb7u+kRC1e49SxjtOj7Tuo
 O/ulkayIcKY/mquvplZEDgXgWEoywHMncqjJVmQ07klF6Xufl7lU9dmbALKwqXYoaoQ8
 sFc/w7ialvbAuTEbZN+JRavtSBFUldpNRtEjXHAmUldznbBjWZyv3LX+VhG1gr0e+t26
 Qd0g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099285; x=1796704085; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oDs1FE9089Qd6wr4WzpV2hMn2gmHyXsGgbicGeh/SPw=;
 b=R09Y+BYtqZpayG+ta0O8MREgK9Yfn4mxLSZvrIDgUCi+iFNV8J+/iD521cxTztTv2p
 ZnfmuqeMu79A91fG6952G/z2DbBGpNFYZB0ML6Rvj573Bqd/E4SlGFZnZqsjxQYQ6Jo5
 74gmkbdJJpYaGDjqs05MXNdqEsRuB7Fl1aPk7yUTyI8EY63Ffa6aiKJIFi8yk74cHUf7
 Uhek0LT13QzfZRDLCFLT5IpgTSdWDvjsY8SuZaOb4FYn6RozTcM1Drioz+TcjaS6zuAb
 dVuaVhWj0G7PHu9nU1KMvqw7+7RBBhPmxHagxsWKixXfSpZTCrdN2xAakBjN1JCe7ggW
 veYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099285; x=1796704085;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oDs1FE9089Qd6wr4WzpV2hMn2gmHyXsGgbicGeh/SPw=;
 b=Jp171GcbexTVIJoaerlgrH9TzQsWyHNEBpojitJy2Xiinpfr22JbX1YECPV/O4ZSzJ
 V+grCXDxgA6RzPOsQ9mmQVnXE96owno2Hk+jThy/hAmvQu87rJwiIzexQhwc/letRaCB
 ppUa1ilt0qPhMRokEdtDGci7M9FOqZPHHf7T9Iyfp/yGonk4qgORx72W+1VlTrsRgYKn
 DX51CHZ6Dneix0p3aKDJgemoJ5T5dqB+0VzyGQMLlN5DjMwy5OPLlGgh+Bk/DYOhBDQG
 likP5ZWxSGnWyBw5SW3iU7cI0wfIAs9xyAiveXRMOiIHp6rKs6p/WV7vtWGgPD+KILC6
 UP3g==
X-Gm-Message-State: APuU4Z+C9vi1piOUrf6lfzaSkknLKEQjfo7g8Pn6SBGtjBooAqUVi2bN
 wDB4SBUE5Jd1HrbBj6/dTvg2gR4kP8+soJMrvkJZxo0bCWp9YqzhMXYfzhpW0jUDx1emekGQegm
 bmoAnU3LvRjAsO5Em0xp8bBaVZvXa4pnIJRWndfn6zA==
X-Gm-Gg: AZFdTZcc3edvgnAktfVZnF0Js46mD1H/e39RHw0fJIg6lKj+BJp2+yQoJQZ0ZdgLIST
 PIzXLk4a6EOn8ZjP58EKa64PzoJwlfIgzdglAz7rWWi/RY8DkDuZxB0NdS/CJU4qHrxqq1xUvyQ
 H6H6uUgRnawpOCJZP8ZuDvRAIYZuPjgtTMDtXM65IlBzVUmDsCybtRv+dsevDoC9TvaLo78Bang
 qagu/Z8UfNam4/dVG8Xp3XMLHY+CG7TCJgZTY3moiIUj3xPJA/EIAAGMkNaN6bqiWq9uASXP9k7
 fsAz8lHxI7OW8l1B4TOCjBbIm4eyv5Od342ljqCVqKF597BPrpZBSTNUcbXdY8ypFKc0hypumCw
 yxflMMZFT7JZlGGc/zIIqc+6X0lHlGaP+A3ujz2JzZcUw2EjvxFjGnKVwCXFVuAbFbOW0bNzX2/
 2lFZaFGGNNvrhP
X-Received: by 2002:a05:690e:d5b:b0:67c:2b34:319c with SMTP id
 956f58d0204a3-67df447c750mr14745531d50.78.1796099285067; Mon, 30 Nov 2026
 20:28:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
 <20261130-s390x-resettable-v1-4-84ae89a7bc53@gmail.com>
In-Reply-To: <20261130-s390x-resettable-v1-4-84ae89a7bc53@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:27:55 +0800
X-Gm-Features: Aa3M54rHFdv9YUnTzhac53sGgbttCZGSMr-fzNvdWWUVLaMVCy4N99NheburW4g
Message-ID: <CAEUhbmXAjuhbtSd-V-bRCAbuLN8opQB8VG7cUS_7KiA-NNTspQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] hw/s390x/event-facility: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Jason Herne <jjherne@linux.ibm.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Ilya Leoshkevich <iii@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Cornelia Huck <cohuck@redhat.com>,
 qemu-s390x@nongnu.org, 
 Farhan Ali <alifm@linux.ibm.com>, Jared Rossi <jrossi@linux.ibm.com>, 
 Zhuoying Cai <zycai@linux.ibm.com>, Joshua Daley <jdaley@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:16=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/s390x/event-facility.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

