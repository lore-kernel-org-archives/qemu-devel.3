Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375EF606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RCXoQy0/;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KEaS7v0D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd0qR-0002xq-AA; Mon, 14 Dec 2026 02:51:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0qP-0002xf-CK
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:51:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0qM-0003Tv-Kq
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:51:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797234694;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=Y+vR+78R20xM7eOg2E2njroCdx9zmQRfHZtU800yfv0=;
 b=RCXoQy0/cP52+Kd8j9jzaooRjUpE0aBnwLjzz4zBQbijp23QK9kAGCOv5StwucWxzT1Q26
 Fg0h2Vzyk7SjMUI3vpUVOdUGwvkcjotd8xpsw78UzpyEugyH5+0Ru4dXAHG6FQE1vFJhqo
 zP48Xxuxm1aPo5l9CiP8ocbttfaXc9o=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-216-Rgv1LgeMMuSg81ED6QtPkA-1; Mon, 14 Dec 2026 07:51:31 +0000
X-MC-Unique: Rgv1LgeMMuSg81ED6QtPkA-1
X-Mimecast-MFC-AGG-ID: Rgv1LgeMMuSg81ED6QtPkA_1797234690
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a0284121c6so3581805e9.3
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 23:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797234690; x=1797839490; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y+vR+78R20xM7eOg2E2njroCdx9zmQRfHZtU800yfv0=;
 b=KEaS7v0Dcdv0LIErmVecG68skj0QCNJpQs4TOKtsEoiEtvLaW2M/qLQ7lTCq3u0zuF
 RKJPSZMuZ11Bi9K088oO48ICW38P73v6wayO70jx5VY3QeRIwbNOUrxk94T+I2yZSg4g
 k8bwlQU7fQ8oAtanrpS4vn7PkuN+mbYPYC8B1TAHCk1twLDu6zFjQStM1cKuFi7HDBS8
 xduDTLXpLbzjbEczTwJehF1ujLLtff+BXVe9GNowC+7DGc1k0Ms5BclfYanBC1L4364X
 EhavJa6aUCeKp5+4soH2t8xOMm5QjRNYGQzigmlcfftpG76aH43o9/rgtzR/EZ072/J1
 tXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797234690; x=1797839490;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y+vR+78R20xM7eOg2E2njroCdx9zmQRfHZtU800yfv0=;
 b=Rp8dPztt/ZzFHOc+9PoZitGJw5v45hgQ8vjRanwnzG50ClmM1asMof4pLwMO88mgX/
 nx+uQc8NiZny+evgv/Uv0Ki6ihahmSmtP2o++qWeDnBFGG+qgk1f+E9M3/l8tkvfBdXt
 0kPpO17dkz38xmbNEtzgBEykrh6inV583MrZNaFHXN27hQiknwxEViQ9tNNwfiyvFbm1
 KHtXuAD4p0OlOVVhu3bP3+BLdfhh3uh0ByHIUu2Wh5ZPYDGI0w6z+eUWYsXXKpCWma6R
 bJlFzhFwF1NKTucRI1wfKXKYElXebBETWpArje2xBT+RguU3sAPcueWcjmkRQeQFrEIU
 uC9A==
X-Forwarded-Encrypted: i=1;
 AL+hErE2tm+zwmicMRnHlZb0PN9e/qQhvZ10pOQcG1AlRrnVP3Lsr+lrQRCvbJfXRySLUoVDdmNi6kB+h61A@nongnu.org
X-Gm-Message-State: APuU4Z+xL1dP+K5hHjLiRwM+4gY6SRQ6A/gRvhUYlH2sGyYZIWc0J9mG
 wUIrDTX8UvaGl/ipdoofdjHIXo2oU89MYlgzJeXl8rwIXEGQX883szhbM8YpAeofwqmK1AGz3KG
 rjDZL3glg16AnU/HQnTr1kF8HaqQ1R3vnOQLHMe+YK9/LfBwdzxglQHuR
X-Gm-Gg: AZFdTZfqnTXQEMIhI2KINVphhZVaj0QS1tZIjKJIKUZKPhyS6mFMPZjL9zb7j/3/Hlr
 e+Z1SKJAa9hSanAIrZNSjK7pRtflFvLPW7V3/DV4JGHp/YAQuZlYCwlgCOi2lVgYsXub0j714pX
 vVfIVSM06rzSjGpzLtrNTzKybMh/vwnaNDAIN1WEnamzRSQoKRQbfMQkzCIQ7CwmP6t9SEKjrQF
 Bhk6PHac/lTrOsGn9bqnBMGEbuOpEC6M65Js+JuAFRoBrK9G3pkUJocNWYLAJCzaigh1OgZ38k2
 mC8TTYhWc81nHtG1l9XCbrQTvbAWs0UxUwATjm6Dpyf5fCUL73A8Ddj1xMgaCYgOysXdp7SiBm3
 HEJhgD11XKRHGCTD1zNy8/jmtg5w606Bjhz64pk0coP1w+PysWpQZlpMS9BtUd8glbZ+BUPgh20
 1ftqYIEVahidJwuw==
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id
 5b1f17b1804b1-4bd828c240cmr29973345e9.29.1797234690146; 
 Sun, 13 Dec 2026 23:51:30 -0800 (PST)
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id
 5b1f17b1804b1-4bd828c240cmr29973125e9.29.1797234689750; 
 Sun, 13 Dec 2026 23:51:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd84d3c197sm29377235e9.9.2026.12.13.23.51.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 23:51:29 -0800 (PST)
Message-ID: <1631cf17-1630-47f7-80e5-ad5ba5d491c1@redhat.com>
Date: Mon, 14 Dec 2026 08:51:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/vfio: use object_dynamic_cast() when iterating over
 AddressSpace containers
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, alex@shazbot.org,
 qemu-devel@nongnu.org
References: <20261208125813.1929513-1-mark.caveayland@nutanix.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261208125813.1929513-1-mark.caveayland@nutanix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 13:57, Mark Cave-Ayland wrote:
> If a vfio-user-pci device is added to machine followed by a legacy vfio-pci device
> then an assert() is triggered in vfio_container_connect(). This is because the
> vfio-user-pci device is added to the same AddressSpace as the legacy vfio-pci
> device causing the VFIO_IOMMU_LEGACY() QOM cast to fail when iterating over all
> the containers in the AddressSpace.
> 
> Switch to using object_dynamic_cast() for each of the AddressSpace container
> iterators in hw/vfio and ensure that the iterator loop only proceeds to use a
> static QOM cast if the dynamic cast succeeds.
> 
> Fixes: 5947f69b6363 ("hw/vfio/container.c: use QOM casts where appropriate")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4851
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> ---
>   hw/vfio/container-legacy.c | 11 ++++++++++-
>   hw/vfio/iommufd.c          | 10 ++++++----
>   2 files changed, 16 insertions(+), 5 deletions(-)
> 
> diff --git a/hw/vfio/container-legacy.c b/hw/vfio/container-legacy.c
> index 50ca5a3a7e..586fa50ede 100644
> --- a/hw/vfio/container-legacy.c
> +++ b/hw/vfio/container-legacy.c
> @@ -622,6 +622,11 @@ static bool vfio_container_connect(VFIOGroup *group, AddressSpace *as,
>   
>       if (!cpr_is_incoming()) {
>           QLIST_FOREACH(bcontainer, &space->containers, next) {
> +            if (!object_dynamic_cast(OBJECT(bcontainer),
> +                    TYPE_VFIO_IOMMU_LEGACY)) {
> +                continue;
> +            }
> +
>               container = VFIO_IOMMU_LEGACY(bcontainer);
>               if (!ioctl(group->fd, VFIO_GROUP_SET_CONTAINER, &container->fd)) {
>                   return vfio_container_group_add(container, group, errp);
> @@ -640,8 +645,12 @@ static bool vfio_container_connect(VFIOGroup *group, AddressSpace *as,
>            * create the container struct and group list.
>            */
>           QLIST_FOREACH(bcontainer, &space->containers, next) {
> -            container = VFIO_IOMMU_LEGACY(bcontainer);
> +            if (!object_dynamic_cast(OBJECT(bcontainer),
> +                    TYPE_VFIO_IOMMU_LEGACY)) {
> +                continue;
> +            }
>   
> +            container = VFIO_IOMMU_LEGACY(bcontainer);
>               if (vfio_cpr_container_match(container, group, fd)) {
>                   return vfio_container_group_add(container, group, errp);
>               }
> diff --git a/hw/vfio/iommufd.c b/hw/vfio/iommufd.c
> index 97f6470643..4ac312668e 100644
> --- a/hw/vfio/iommufd.c
> +++ b/hw/vfio/iommufd.c
> @@ -637,8 +637,6 @@ static bool iommufd_cdev_attach(const char *name, VFIODevice *vbasedev,
>       bool res;
>       uint32_t ioas_id;
>       Error *err = NULL;
> -    const VFIOIOMMUClass *iommufd_vioc =
> -        VFIO_IOMMU_CLASS(object_class_by_name(TYPE_VFIO_IOMMU_IOMMUFD));
>   
>       vfio_cpr_load_device(vbasedev);
>   
> @@ -660,9 +658,13 @@ static bool iommufd_cdev_attach(const char *name, VFIODevice *vbasedev,
>   
>       /* try to attach to an existing container in this space */
>       QLIST_FOREACH(bcontainer, &space->containers, next) {
> +        if (!object_dynamic_cast(OBJECT(bcontainer),
> +                TYPE_VFIO_IOMMU_IOMMUFD)) {
> +            continue;
> +        }
> +
>           container = VFIO_IOMMU_IOMMUFD(bcontainer);
> -        if (VFIO_IOMMU_GET_CLASS(bcontainer) != iommufd_vioc ||
> -            vbasedev->iommufd != container->be) {
> +        if (vbasedev->iommufd != container->be) {
>               continue;
>           }
>   

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


