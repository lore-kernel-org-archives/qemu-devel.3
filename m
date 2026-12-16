Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0F3606A33A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ic7iPHO5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pUgfwU2w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmD3-0002w5-Fq; Wed, 16 Dec 2026 05:26:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xdmD2-0002vo-6V
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:26:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xdmD0-0001Eh-P8
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:26:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797416766;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=PtfMt9DziYjjpOvmt6B4NhxFE1RWS/aGDel7Q8RpKzs=;
 b=ic7iPHO5yuy5j8ZaxjqmQP+aEPMvt7sd0i/g1GLdQXniu07UfVDDAnhk+c1QThcoIYGevp
 SBSHr96jiX/kqwOcwfIC3NUrJ2AdP6maxUuG7EZuX+ezE0VI2susXgLl0TIkyysrN0fIba
 MhbFBIP47vN0szbznGtLgHwm42dTYOA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-ftdrVW3dMdqg5uuRPz9IRw-1; Wed, 16 Dec 2026 10:24:09 +0000
X-MC-Unique: ftdrVW3dMdqg5uuRPz9IRw-1
X-Mimecast-MFC-AGG-ID: ftdrVW3dMdqg5uuRPz9IRw_1797416645
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48fcb657f32so1257228f8f.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797416645; x=1798021445; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PtfMt9DziYjjpOvmt6B4NhxFE1RWS/aGDel7Q8RpKzs=;
 b=pUgfwU2w/j6mRdmyEyp4jsz1ksi9kzrWSvx9ZXVKe7rHw2dhJjrj6pEy0KrufwIoID
 6hn+0azkRbpEkUfp7OcvaQvimnPclQqEc66C3DKQKZ9CKQWn8vXm4s6MsQAE9lZNKxGH
 DcK5I2do76FnZla9WnVmILM0cHYPJxkhMDKmHanqZjnw4h58ceaaaVukvd8JakAhcKr5
 qIAsUq/NhdgPg6CPnEjSUCVpH1nLZ4T/rSA3e/A49WSNnrL29ysDCtUrPW3tKX8jwHH3
 fr3zhF0L+LRlg460gFKVi2I/+NQQRQtzSuAuZjDLTNtrK+3VYs8Hcn+2jDzhRkPy6say
 mmLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416645; x=1798021445;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PtfMt9DziYjjpOvmt6B4NhxFE1RWS/aGDel7Q8RpKzs=;
 b=f/dO560DwSvdACMeVQ7IpEcKgDep247T09TYOrUCXk63FGEDMoHiKxT/J1gN59jlEr
 rHldujdZGRyEA7zuISLG8/s18FVGyl6OSkXhnJ9CByL1IODlTYoEtjuyVOQG3LnsB7NV
 6FzZsm+Fk4q7avtbQLSYsDLfjqylWj09hAQcoKCYtee/+NQiJG63qF4tFHEn3I2/Fqg3
 kQNbj7pKaOFPyWceNogsIUmd0YMC4LVy23G6c0i7jBUkuwok3CM6EW+jj8coD/DNu28J
 k/gt50zox3TTIXjAqnOHnMGFALg4uWoGLisVAjSbw3kXOHJD44OvJ9/KAk3dAS/51bGY
 AmGQ==
X-Gm-Message-State: AB4q+uGObYMA7C5laEU3hmTI/bJV8+my2asQybwkm4NqnMe4zDBMvx1T
 3RpcVl3BT3QjVs8uLxhid2jaTkrbfS2IUQcTfWGod8P5TuEO3xv+Jk00+FGC7PLI87Et+9799KF
 PNDnYDc02dKS/oUazdWxDRyaokQ6F2Hek6WSzSGBjKc/TOlWXiTzs6+P6
X-Gm-Gg: AZFdTZcmURNgNufaGDXksVtGd/35VQn2w4K/aE8lq1AHZF5nYS4hJ8Zu7iuTQ4CpMei
 7HXWJrQH82H4esDmUSa8ZxoT6tsiJR1DF2qkz6yTjl+3Hwe/yUajF08kRJxpC1GKspwjOVH0/Kl
 cm52BhKI+ZCMG+Vy7ZLDgCLXcR1qQORLWNNyyjMlAbxqB1O9vfu4vvCZ4FYkSmHCksYtE9T7FO+
 V5NseoZt0hwhXI4Ltc8mSFkTI0jaG3qTcQB8NzdUvE4sgvcpkXgBYbE7pNWgARX4Kcq62wqn2L8
 Kln/1TpqlASPJgGucMJfwrC6+NVWHrVYHsrOWxeJCSmwern0qTZffqpZYivzGA1xNwkURDcqkOa
 9n1vm8Sy1kLng3XcdMM0gZArKfxI4ux4DWKHHdD5gI2tClxpwhffiknI3sUhR1tPAzT61FtnuB5
 6y/pogo6GqJ0Iwz0arvpY=
X-Received: by 2002:a05:6000:25c3:b0:4dd:1803:25e7 with SMTP id
 ffacd0b85a97d-4ea7c8517a7mr3420937f8f.19.1797416645455; 
 Wed, 16 Dec 2026 02:24:05 -0800 (PST)
X-Received: by 2002:a05:6000:25c3:b0:4dd:1803:25e7 with SMTP id
 ffacd0b85a97d-4ea7c8517a7mr3420897f8f.19.1797416645096; 
 Wed, 16 Dec 2026 02:24:05 -0800 (PST)
Received: from leonardi-redhat ([151.29.76.238])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327a1dsm4655361f8f.34.2026.12.16.02.24.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:24:04 -0800 (PST)
Date: Wed, 16 Dec 2026 11:24:02 +0100
From: Luigi Leonardi <leonardi@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org
Subject: Re: [PATCH 2/2] hw/uefi: block unauthenticated removal of
 authenticated variables.
Message-ID: <ayJmssZ6YtbmaLMF@leonardi-redhat>
References: <20261215152224.59131-1-kraxel@redhat.com>
 <20261215152224.59131-3-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215152224.59131-3-kraxel@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=leonardi@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:22:24PM +0100, Gerd Hoffmann wrote:
>Removing authenticated variables requires a signed update request
>(with empty data payload).
>
>Cc: qemu-stable@nongnu.org
>Fixes: CVE-2026-152197
>Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4666
>Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
>---

Acked-by: Luigi Leonardi <leonardi@redhat.com>


