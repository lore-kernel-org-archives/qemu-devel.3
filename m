Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D0A606A31C
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 21:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1Z5+irq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXPmn-0000tM-8f; Sat, 28 Nov 2026 16:16:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <georgeibrahim213@gmail.com>)
 id 1xXOPe-00076t-5a
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 14:48:46 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <georgeibrahim213@gmail.com>)
 id 1xXOPc-0003EH-FS
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 14:48:45 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3adef977ad9so68406601fa.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 11:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795895322; cv=none;
 d=google.com; s=arc-20260327;
 b=AQ3UoWSnc98v9Fj5pJUL/Y+Epdf1RII+8CRwF2e816yWpfmZIuze8PRUfCPylDZLDF
 o110qHIMYi7gX/lSdfKzNhN1n1cw3GqxjAIqz33XTdLb/YVG+Xabn+R4+WsQWPn39loF
 6NhL6M8e5hE/H6H26KlDiBGTba/5yN9mNbf3IjgIG2PS/muzEqlkbQQWppXpQqJzRMIt
 Rkg8lVr6kDKmAsf8VzI6HHky+sup8St4rlTvQy4olzVzUQtQQej+9KpLk2iymQyNuELC
 hRZG5I9C97swZd86JLsI7t4fx+ZoXNB5pngOKyP45nLmIeqETbyQDsTrP+RuMVkcJIQs
 wwTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=ZFdwagaQQjBxbQ5PAtmwtVofkSdb2sfi2pFUe4xqgYg=;
 fh=hotzQinORKmgC/hzVttitYhHlSII2KbOAmGtToZ3w1E=;
 b=pHqI/ewW+oU8VU/nkFAc2eAifBO4bCtqyUeaSuV504OnNg6wqL0ZzflWcVqCBfbrTy
 HnT/pXs92fsKJQng9KTY2Hg9j0fqN1PM8H90NhAgLaEOiUaiRKeCcvK8+t/+mIkXzCy9
 h0VE/Ft29G3KCDdEH8UoIYaf7eDUBcjfToQ2KmlvcLZBOzEo4o+ubh3LIH4BtcppHXm6
 qMTUtn8ZovRDiPpquU7Py3pk4B3Nl18q02POhfYULDEoNF43aB7E4JeawyXO+v6eHTS+
 o0px3LitLXj2y++hNs9/E6dlg8m99IRmsAjMiKzrJSPUz6BG/ckkPYFHd1BNqgVtfNoE
 x66w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795895322; x=1796500122; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZFdwagaQQjBxbQ5PAtmwtVofkSdb2sfi2pFUe4xqgYg=;
 b=q1Z5+irq2M6HYH4i1/FEQDsiAtC2ogSlhy0QSIBjLOmMayy94mxeiIt9kSw8Mg+hmS
 8BE+4F8IdWdmlES7o06bZmQFKh9uDTpXBNURkMuWONc1dGvyJ+2UciAhXlsxwyYKsJhk
 XGsvTtxj3Yzd7+gl5fRaWpRn8t5ZeSxCGfBEDiC8HiwoiXJe/X4hPvtR7dTEDcnBIPZd
 Jex2ru4g+D9KIzpnnz6mxzp15EH3e+PtHnhCugucEoJr7It5JijUcdXGo/PXTVIBUDfj
 Drn+EDcdCWrGwzm4yWy1y52Gt1sVghq9sALXafZ0Rnw/YUkdbZxWjf9xhRgG5VZYelnw
 nIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795895322; x=1796500122;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZFdwagaQQjBxbQ5PAtmwtVofkSdb2sfi2pFUe4xqgYg=;
 b=SKvjlSSUISV4ipiMqE2jh/52VwS70HNXEsrOGuKf1qMAXRC4kTXqpiHAoYk5ThkFW4
 EljHiHrAkkLkVuHfIC2NRsMwthKgsx1MwvFe90vh+fSAqEdTqyVgauG8jVGKs10j7UOI
 ihsGa5MdId/eu1MTVJoqZLRIm8SYQxPBJ1MbXxfirHrxZPLg7fz6A1rf6pXVcw4/r753
 kAQPCOyAb2an90Ous+xvLCws/zbKxipTEmT3lP0LofiTj8oHzylm95DOrR8U7Us68iMe
 LrQpA0d/9o1jJkuYNMI2kGYHMKYgsNZTDCBA8X4cPm+5DfI5kS4H4w0fSY+qqH5WywFW
 3B6w==
X-Gm-Message-State: APuU4Z8SxSc/mgmWeXYQbNOB1HWLx+bSI62R79O9M7uB5iWme3JuLeSE
 adx9y6TGZvNhtssrwd184/MtFR019A43V8tF9eeDAFJKI/b895vK8xVknNO+atMCOAvlgz3f4NS
 uXm3KsiXpflSu8kcCfzNab378VBssAaOGiBHn
X-Gm-Gg: AZFdTZcyKLJIZYMAoBpaSrn4/xFVfzusI1FHFhRiV31rjlUUHD8V+u2rc8BYWW6G6k6
 OPT7WGi/RurerXiKAYA6oHUyyj6sVDfI5g03uYAXv8vXJgU6mNEby/z43UYRGQXo4VxbhEpLvOU
 MYx27mhOS+regCWfuaEammn1xGw6QrB5Qo1LFV232QGWKIWY7sdq0ai8Ev+rOdStYHMvDu1CmiH
 9QQMxgrVeLsmQISeIKm6MFHb9Uu7k5cegD6DUIsOBL6OxkVx9l9maDB1qUGQ5BKNN93sabpWMDr
 SPtPKZcQau075J49h+I0+fVPcmSozLvHX9yoJzKoOt/2xcSAntH3S8qQM87+0pF198zbfV9RYx4
 0qV72Jb+AwScC4mt2srpC5h3+Q+B18CNa+Y60Q9hshZUsCRzlu4QkJQR8HNQHQQIAB8Eh8SgT71
 hf62flV9se1LpxoovOkta2xNVBrykxQKOkTXaFC5/+5Y4eWIDc5oEe+K8=
X-Received: by 2002:a2e:be87:0:b0:3ae:25c8:dca4 with SMTP id
 38308e7fff4ca-3ae7fa429f1mr82062821fa.26.1795895321388; Sat, 28 Nov 2026
 11:48:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: George Ibrahim <georgeibrahim213@gmail.com>
Date: Sat, 28 Nov 2026 21:48:30 +0200
X-Gm-Features: Aa3M54otFjFbtAq7JUrkgm65VuAZHFH1NuhJx6LKm1vS2FI6UbrSJeTAuFNrVB4
Message-ID: <CADVA2=UfvS-pmAK_8jUCYFR+gkLq2uUEvJ2ZoRoNCANA5penog@mail.gmail.com>
Subject: Bite Sized Task #416: Auditing strerror() in accel/kvm/
To: qemu-devel@nongnu.org
Cc: jsnow@redhat.com
Content-Type: multipart/alternative; boundary="000000000000af6a6306615b76f1"
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=georgeibrahim213@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 28 Nov 2026 16:16:38 -0500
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000af6a6306615b76f1
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

I am a new contributor and would like to work on issue #416
<https://gitlab.com/qemu-project/qemu/-/work_items/416>

I plan to start with accel/kvm/ (converting strerror() calls to
g_strerror(), or error_setg_errno() where appropriate), avoiding
qemu-user/shared post-fork paths as noted in the issue discussion.

Before I start, is anyone already working on accel/kvm/ for this
issue, or is there anything specific I should keep in mind?

Thanks,
George Ibrahim

--000000000000af6a6306615b76f1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi everyone,<br><br>I am a new contributor and would like =
to work on <a href=3D"https://gitlab.com/qemu-project/qemu/-/work_items/416=
">issue #416</a><br><br>I plan to start with accel/kvm/ (converting strerro=
r() calls to<br>g_strerror(), or error_setg_errno() where appropriate), avo=
iding<br>qemu-user/shared post-fork paths as noted in the issue discussion.=
<br><br>Before I start, is anyone already working on accel/kvm/ for this<br=
>issue, or is there anything specific I should keep in mind?<br><br>Thanks,=
<br>George Ibrahim</div>

--000000000000af6a6306615b76f1--

