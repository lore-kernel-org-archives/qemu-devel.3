Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A48606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPI/TIqe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNeE-000846-SJ; Tue, 01 Dec 2026 08:11:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeD-00080n-Pd
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:11:53 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeC-0007RM-Eg
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:11:53 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso11570618d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130711; cv=none;
 d=google.com; s=arc-20260327;
 b=Xt3ytfN5yjkgUY+mTddw+tJS1Wi/umHst9wCBZJMTEbQ67vMGyvfn6WETrFJfSDLEe
 a2LaWPRhk8cGTRucwCfqnWBxDCUsnHFQbLQyg2VZJlRSSdKMRbyVl1ct4iI37eb5fIBR
 Qyd7d5ol+Ombyv4khc0jcgbuqRmSXgeGmaoIKpisyb+Cab6vwyvftP9rizoTo+nxwFBx
 qe7EZKpvOjPdKULq67dYykcixoAx+wojV0CGQeOOZbh6rT9Lue3KPiDXRX/zfFkNnbGU
 5I1TRoNK4JrFqrUKukNzcnT91L17Hc8XgNs4sfuMuxOVSvnY3UyHSOPQeT2CWnNXPWU3
 chWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UTgL/Zkuu87745/2WmCDcqunvqYxZojOy9Pm/nvtWy0=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=VlEsjdQriJ5kYGxPzRyzbS9HVSWtmUwQiTOXCHbKnwGMDJTrFAJiUgbZOoCeLJUgB2
 pX7ABkq2+K9WQP7j/dTn99aHRI1pbmiLZ5avZtDfTcpdpfupYqmBLn84jQGUN4c2skzW
 qs74o6GOiEPg1OkQPaA7EJaLye6U7ZIcszfwuiBGw26wOKN72O5dChsMtuL6qpxXcL7n
 Jx6v3tQIUaySYBaXB4Czi9rbOYQBDZg2jrIVO4QqCr4HUGHT8KgorH1qcqmvcfwYQkxq
 AI39+Yml8IOt2OKPdOMTe7MnlyaMICLo5UTV7jzehC7RohhzMfm7SmnwPAamPxmjDchq
 UUEA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130711; x=1796735511; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UTgL/Zkuu87745/2WmCDcqunvqYxZojOy9Pm/nvtWy0=;
 b=MPI/TIqe3hsqgy6Oh5Mi+SEjGTnh4N+Lyh9UZ3ExMS+rmWCE7tmlLqsxx2rvVK4bmh
 l5m4bwVxW+C6zVRN2js7dokI7qdNzoPWi+grBoFTZw4OTY3rSlOUdftwq7gyGR4L4aeS
 a4wujjpGqqwXPTByZjJbnNEzzoqvocT7JQpLHhizUUpLqY1fKoTyMTFnjBaOMUO3B4V9
 FVjJLYpjUm/jkpSmrU9eNgtbkGjdkQqOV9Lo+6lOEK+0U5mtwUINAJqJ5I76LnLdUSSk
 h9NB7x7F3fsUnV7YM1BxALW5rZU+62UUPZ8S709p1+R4TnxI/toF39O+UpPALW8qwNnr
 ifQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130711; x=1796735511;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UTgL/Zkuu87745/2WmCDcqunvqYxZojOy9Pm/nvtWy0=;
 b=w/WCo+HzGhbbWTFvnhhx54nPhxd4DZglIIh0OObQ6LnSVr6ZGilWtLN7WlfTW2krWi
 HvwO2rEblbxsmJo5XPnE82Gd+Z0qV+7CJXkY9x1LOt2aCnzsfQkOa6Zufg1rltIPppcW
 KifEUWqkOyG3BJCatAxEsOa7uqdlyVREOEpaHcCRS4IDJM3qAk2tVgsUfmMAZHWr5yxn
 SWlm7vLXcqvQ3oNon1JddL0JthL1EYWfMrScEJpA38+tel8cAfnKHzpLXnS9D7ATX5mY
 gNPN6SxoPqFRpng4nFDCZD3PRU0I5P1VEO+PFtJizoOZEy3vCgsksKbxyYL4wUeStgIw
 Xa3g==
X-Gm-Message-State: APuU4Z/FT8pLalnNuwMvYrgLtzut0H0rIIfiy/+749B7Sgtt98kM/GNP
 /Pc+Uk0MM1YvItYFY/cTkTXxvPakDpdQLXBFRcAAVevg3Hr1IVcyl3STvgfOkvwQglzf2ckH5Q/
 /YDKTIGLIByCErX0KHYE/G22BeefgcQU=
X-Gm-Gg: AZFdTZfOSQAnww/U0QLvQDHhAR+o4RXzNhOjAsaBYLp0lIDLk7t0ixcP1CR0tHiF/+y
 1kdTJlhKKotFjuRyw13JuuSWWI9L+CvL6xL3NSfiqEg3490BdvkrBuhmg913UhWu9zGxGM2rhM7
 ekpK/PzZwmaX7/cm49bSVqR1LTbVSwxT9JypcO2nR5pQh9ICeC4OvRFA5U6DXBjDfNKtHGYVntV
 AN32gFsyEOzREa4MHKWMFWjQWQ8Tl64oILBPLrCR6e2VGDCXNDYJZQRnWFkycAYYMqIsPteNGJB
 VDA8JYiz9Gx7dp6WqS+fdicbnGXW2EZ+yZBfvU9edioNLqqdFNin2pdahTi01l4gpII6iY2eWqo
 XiFtWv+UNN73kzWGWulENOFWstW2Xu08RitFHctrITZF7YIyT9PL8jDGL8sYblhbfvoJHmwj8zJ
 OU+43oGnZtQDIb
X-Received: by 2002:a05:690e:4814:b0:67c:332f:3fd3 with SMTP id
 956f58d0204a3-67df4423182mr7550188d50.28.1796130711247; Tue, 01 Dec 2026
 05:11:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:11:40 +0800
X-Gm-Features: Aa3M54pdNlw-I0Cv1eLzuQ6Guz8Z-lHQ4WRQ2buTzYNkhgoOW8qLiHA4XNJSSoU
Message-ID: <CAEUhbmVaFnHiCfP1QaTsJngptFsk=NONHAGsLOfLJ8Bnr+VHxQ@mail.gmail.com>
Subject: Re: [PATCH 2/7] hw/i2c/exynos4210_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> exynos4210_i2c_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/exynos4210_i2c.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

