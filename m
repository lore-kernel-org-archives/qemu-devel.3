Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88338606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLzDWDk6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFT5-0002oZ-Ed; Mon, 30 Nov 2026 23:27:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFSz-0002jd-Cz
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:27:45 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFSx-0000VH-Vi
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:27:45 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db763cec7so11507970d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:27:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796099261; cv=none;
 d=google.com; s=arc-20260327;
 b=e5Sm0OxvQOSF3iGDDeGhDAHDJPC3h+mbRmUzRc8hKFKzEhW/p9UBJcU3ypmGK60PLf
 E7IW87YJ4GGw8boXCY2j2fSOWDZ8L6oWZj8XP41vT0XN9Zh7hv++wKPMDg2HdpWWMBLc
 +b1xHgu8K8HJAidbIwLGvzx2RACesSiY819+BarYRCbOmsQOfWmeWq/ISyzRTNuvvONV
 9+TMusQu/oRvfits4RwViOe24Wjx4tdqhuiDw7LImecuGpQ2i//ioWF0DGSfXf5cb5Nx
 t94Nfoh62xi7Nj0lTReQ5fXGllA8IUFF6pOdrNFgjhZ5aru6dCblhVzIZ1TZp3pybsiR
 2hUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TzePnTRDGqYanMrwFfs+xCjOfI+gfdBhFEofZ+CU+x4=;
 fh=85pFep1+OEAKKl362QBmp3fTZDyeMSwgrqEBKUd9duA=;
 b=CvrNTzTOls8wYmynxi6kmZEI49XQb1/g4mTHWbqmzR13HBtXzUYnYbxEiYoBY0hx7V
 TK1d7PPKCKHbPvD0V8F3HRsMudQPtA5FNZeb6JR3vRNAvM0e28X6fFxlhdqOMYn12392
 Dk2lgabbgZddQsrnJRMoJBGNEGfeZ7Vrqc/0qXon0RvE6WLv2KqpfFUy/IMEtSkI+grs
 4RIXHSg0Y1LSfHXS7cq+PVhV+QrL9V22jtC2U0V7qe4EGvuGr8UB5G76x/W87Os9WXWB
 OoT9HUbk6DWCtl6qL7h5nHXMoc52s4XZZVzlixkcTl69iJSWZ0WHdBMqRqIQ8Z1wK6MH
 T/+Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099261; x=1796704061; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TzePnTRDGqYanMrwFfs+xCjOfI+gfdBhFEofZ+CU+x4=;
 b=mLzDWDk6bknpABXzXcfVXhHqjcts0ouRKaFxCv7cpgI9bpBHDSAu8mHcFNRpclPxO0
 bbBhrhKj9ibSODy4JXEGKlHtr897XOuV8h9jc2M2GtxxrvGdbt4o4d7neUgZo24C9WZo
 BWyPaU70cqfk2Jdb1EQ/eH4QwR3R++dpIrZ25SmYLLoQs2W1Y42lJxaptF8p7gMuhvh8
 8hX0Xw+EPlnNtofnEVXNDbCU230IN1/u1W6Dfyze66w4Jm0Mka/wdyUaAydpPg3atmsl
 DIujIAw0crfFZ67ZeunPi/kHhuqrJOf1fsfHUb0P/FYZP/xervNZdLMJhWb90qxxE4gp
 Zr7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099261; x=1796704061;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TzePnTRDGqYanMrwFfs+xCjOfI+gfdBhFEofZ+CU+x4=;
 b=zyXdpdnV1VoEhq7Z3Si9lKFQk+nOfpyS9ebFWf6ueAeq/9a6RZx+3Y2Ox16uiwIInP
 u3I2+9WLXBXY9PIdGpZ83HKIdEXae6TK+iKlDGXWN5rBy+BdoqpC6d0ctb7FxzX7dOBe
 YOC718cE120UcP5M1W8EdjyfNIeLqV1HIwd0XjMlTbDwiFvgjhdWuNFQJ/yTtihkFh72
 eR7ql9+l7zInVzSOPHNB0Q1TqY7Xtwx2EIR1YXyZimZwm4DBG0vU3QFzOkulbZxstYpu
 5wSHCb51cbWdylw/+JhTUBTFSBGmWZ8vDmNkfb7tev+0sntBAI3gw0oVD65ZfsxhAb+g
 uRNQ==
X-Gm-Message-State: APuU4Z9iWKsefJZ0ZY4iHF8k7MQ5Cn7bJLOn+GcWyZmc2sCjwPT9N/fi
 MNLFn5gw47asytyRV9bCpce9riq6efUgo8LHx5WRx9NfdilVgE8+MIXHrZzEb/utlUWqHn61YTx
 9J8Xjrr4E6CjpzcJcxoT8YNzhzrQdFmU=
X-Gm-Gg: AZFdTZeuHjTOoR6jRinDYi8pLuvi8dFzJVbhSVMwxM6f05XV6E4Ak9fbPYk0uZkNgSU
 LtBN9BOaQTSjgTmAYu64Wddzwhs/xFUb+2WofOLoZt0jB8WUEwRBuJUqjvlVlbxMA8/onaLwuHH
 5GZe9A7Y5gVOv2kIxWBeRwVPqY0S2NPIRLfbgo6yxGhu1FOQQqXxJXxfC+Avl6gbl1b6cFbIFJq
 6IRsQQRR2YfGflWkt7/6ykqalcj3Sq+MpTzV1d11QOOdju7jh/1ZYnBniiNItKq+b6m9uzOj6b3
 KoGO9A8jEsEEVbx3VAqwEOK2WQ2YGNF9A2aezLdIjwIzEcCJ4EqWuqiqRbyHfm5/QVRRztnmiWo
 yqJIpL7GNDj3yPnpEABLVVr8P14sRONn5sYS4eVpC1S+03d4VhDD7ecYXu8EQEzqsIGs=
X-Received: by 2002:a05:690e:812:10b0:67d:ea5e:e50a with SMTP id
 956f58d0204a3-67df442605amr9206133d50.46.1796099260246; Mon, 30 Nov 2026
 20:27:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
 <20261130-s390x-resettable-v1-3-84ae89a7bc53@gmail.com>
In-Reply-To: <20261130-s390x-resettable-v1-3-84ae89a7bc53@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:27:30 +0800
X-Gm-Features: Aa3M54qqI1O2WcHgRHNpVvydoWCRpo-GkKVpbElyLIsFk6BUvI1XySXXDB75WLg
Message-ID: <CAEUhbmWkJ7Q9q=_T5H7ybo3Hzs+9qt_KQiLtMQtHPFN_z7rRaQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] hw/s390x/ipl: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
> as TYPE_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/s390x/ipl.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

