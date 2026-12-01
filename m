Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDF6606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ys/wsYB+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHsy-0000le-R6; Tue, 01 Dec 2026 02:02:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHsw-0000l2-0H
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:42 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHst-0000CZ-NC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:41 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67583c777abso12013927d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:02:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108558; cv=none;
 d=google.com; s=arc-20260327;
 b=lEKR1tcHh9aVSTI7ErmRY7iLQX5sTfWNLnpXJ9l+Y8ddSs0beuhnNJGZWuAEsZ0NYK
 szAH6FNX/+tm4z56YY4a3v6bASYtUdsJrYWy8zznqK+2MWB8NoVxkjU2CXdJ98HdFfTC
 651rewLcld7HT1utiL7dFL6SwDQSstGbVMsrnulu/8wXec/O2p2vVB53fq/WMe+G8Gu/
 jYFMPyTpRJBUrpkx5AOZV/YGnl+Qc900GsjvQjkDWgan4oVwjZ8UOgvoaeFFA2fNsVnM
 qsfD9cP22vx7S/skrSwr0GRGG07V0n99WY2asO4X7gV5tKsc3X1vwaEio4ZiRXs6kUiK
 +ldQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hzzuwknSm88Lu66wE2YxQhnm5h/q3Iijt02Akdlau98=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=JEZwk/dKq5mKgw63+ZOknGWfpxPCa00rK2uzaCxRYWaIZoT6siFLAuqDqIHoI0Jglr
 hLySJUJeXr08dntAlnXvDTCTuIh2xvB6UjNwHuyhHxnWQxOHjOlK4/SiEDkxxhtuW2N4
 Rfddd//ymJ9375tAFnrlMcBrs9vhlIW+nPTr46S7QHVkjvOvMpxPpoo/vuKVmuy5lQkM
 tazFYNVikrSD9WLH86InNI447J818xZay3CWofhF1kTwEmQI1zXrRpr+UwnNdTZ+sCFB
 S02mH7vTzxPDGjFDO9EvWne/Iy6IbBqwZKCy/BIpCX5uEA2XabtMS2Vg1JzHXcwmbJo8
 ssrw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108558; x=1796713358; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hzzuwknSm88Lu66wE2YxQhnm5h/q3Iijt02Akdlau98=;
 b=Ys/wsYB+cIpxk0lGm2J7bQEbwVwTqQgXsOOhcptw1/6rV6XWdOuAeKzEaklqO/mqPU
 uuMGwJirNclvUhUWVUODevfpb1aAO7NCLMEK+II1r0LUHpHxWTfMZJsdDCGCI3Qc+zQc
 tstDAUpTBq/T39WkZKvInokHmqBYOofw079x9llSI+lh0t2Shsnr9my6WzJmT0jenVwB
 Lb7KHQqo8N1zhGnsC0U6h3rcZQQyXVFG6hIhYJVgS6MocOArZN/khDif0Oj1Z1oU3N+a
 edTQUD35rcjehEPC0WGVoYhZ4JNHx7AsnT5g44B8e9xkeEqiO7r+HRz8AGMK+TXf4FC9
 tU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108558; x=1796713358;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hzzuwknSm88Lu66wE2YxQhnm5h/q3Iijt02Akdlau98=;
 b=0MQxVzr27DAd9TK0qyvDU9Q7wxPVOPmpb0cWVANJOql+uEB/Q0C5XA4i7MLP7g/Qnl
 aeWzvV9wx3jtpvPf3AewL4Jn7zcVkva1a7UPDXKkZ3x3AnKS3tppXH4W9gHmHdX3iZ3z
 LmMVHL69UHuyFS5bDqiAn+83k+BltvhgeMm41G3UNoJEvQ/tqf1jNaeIk8EiXy7MGkQZ
 hO88llSmyHWCII/uzkeqxZN8GEiZhePlwfgIiiqF8YrGu9BXG3unaqGbchZmf4d1xZXn
 +uB6H/CPkjHy/oJeEvbAdRqDm8ssB7d8iBk0V9iGZSPXF7nuRMfwqdEfutREF32K7vL1
 bIWA==
X-Gm-Message-State: APuU4Z/vxM22/ynN4otVzdzMNchjYM9KBD3Bk4sCcIvWeDteO+VA0Nl0
 vW8SrhHp25SqA5xJdDiGRe4w+3KBqP4STdomBsKK7skb3r6kqdMcGvImwn/gJE6yxNH4KuFQCy9
 +PYYLJ1ue5HPIvHO5BeLI2N60d+U87G0=
X-Gm-Gg: AZFdTZcciHsluzOttkTpAmB/OLZCjaD5cgZcr4I9kb27/bqLG5gVsY8nXbXOqIFdtfA
 s6keZcJX0oxqRj7+TCEPylDqQw0o9PKXs1qhlv01auHc5vZeyxe4+Z3kxx1IJhlTJWkjgX83QNZ
 y/PX4LLY+OGM8y+UyU5Tux/aiw1rHGOSAakClP7vSWYGeqTAkgR74ZOYgFWaEHPbJ2YGke3irgM
 GDIq4LrN1ZnQlYZv31wPS8IEe85THsxg2ltyM0wcwxOXBCzWE7bGubNaYY22Cs8s/NUnyojqYKk
 S8285ow3OCWOrnAqXIGP3cyW1M1+R5pW2kv8Szhm/wjybY83xJLzz1gO2QZAJ/TibFYQP4DsOQL
 g8AtTIVjeqkcd5s3jW4W0E/iiozzYgBP3AFoeFt4mqSvOPUTyweY1bUA5AokT9od32z2ldAo=
X-Received: by 2002:a53:cf07:0:b0:67d:a846:6e0a with SMTP id
 956f58d0204a3-67df4503ad1mr10260408d50.51.1796108558529; Mon, 30 Nov 2026
 23:02:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-7-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-7-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:02:25 +0800
X-Gm-Features: Aa3M54rcmRxrCRbISKmXoZQQfBPSKgc2PeE8uoLLd6hwuntGvfiz7LtjEPvAGwo
Message-ID: <CAEUhbmWU7pLtbJ4497mLzzUEaa-VMDvFS-wJxDCdnoJ+e+PnWQ@mail.gmail.com>
Subject: Re: [PATCH 7/9] hw/scsi/scsi-disk: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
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

On Mon, Nov 30, 2026 at 1:16=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SCSI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/scsi-disk.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

