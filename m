Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05826606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QJSmsqnw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPXU-0002i1-OX; Fri, 04 Dec 2026 04:25:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPXR-0002gE-2q
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:25:09 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPXP-00087o-9q
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:25:08 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso6110307b3.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 01:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376306; cv=none;
 d=google.com; s=arc-20260327;
 b=M6QRs9TIuL0ytmkiG7pBAxWyhvAB5a7LhKWHvpUa9DCkc11+R5oM9m/mExBB92nlQ/
 rhDOPmXD8+kvnVG1oieMQfT0rJJqERQ/jWezrZqFlMGNn6H5OizbQCVcAWty37PgsnI9
 83SSH9mQWVpaejNk/ltvYeUrVGXuzC67gBBohqpnO90GZ1JJ1gETo5B36SNQtFfv7rMs
 Ost8FbRL33DfcJJLlrckB/xCEafb2NFoBjGBrsWdRBgNCqIVKOgn5mddTzkxHjflv/wR
 3nCjZDC5CAXqIxV2j31vfTFW7XU2cqZA4xjvsAOngOxQMrEBv4hZWxaKj+8dpN8Pziyo
 +QiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eiiBPZb6w4wTZ/TqYJEhwGONMpCV2MRYU+wOMoHJQJ4=;
 fh=2DoM2832NpVV1JUDmJGuH+EAfrv/45rrvwJU5bqR20w=;
 b=gzKnQdjW5uHMqfbGJjOixouNoX4fcvwnCaQ5UeJlI39iMLnpnQVhM2hks+O6qqFl0s
 JT8KueclwmRrnMmuUSPDE8tL+ZdNSEsHQUM5Yh4yw1auQEbKBi+X2aswAqbsOyl7Upn7
 NTlhG3LkIUvKr3eQbkLlNU5qqJ6R8Uay393iPhQcrq4DcHQ6NL/E++irEPr/nOE5ltev
 reLU6CnZe2dXAbuKpEYweGIYWjBRnAPeVx++pnsmfS2gtQoAJPL5GRlHMmteq58a/ieM
 +n8hytYlQYdEvThzwiZM4WiLXvM2743byvxzEHhWyR+6bUxlmuLdYTJr4RDKKMFYGCH1
 UT1A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796376306; x=1796981106; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eiiBPZb6w4wTZ/TqYJEhwGONMpCV2MRYU+wOMoHJQJ4=;
 b=QJSmsqnwqxt2GQS1qaIZQ1vMhJVxE1GEb8ECOQamiY10I3G4+KbBbQBIBn1u9pyAI3
 eepsPqCLXh8qoEpiWoDDh2Hl+72RcxAYnxEOjNJ92yscXKdEU0jX78o8LWvqY+zErHnJ
 WBZt2VDRW+8JJX+Hh+bPITUEu3RtM1dQgHZ79KKo8z9KZylnZwHHqKfBH1iEenOzhid6
 RyK1xXePYyI6aU8QZxMtg3JTbI1iRggubESq+onsF9E8BDb3tkEIuHA3TNQAxTYDbDDk
 imMyeXGc1PQkAn34XkO5foK5R21KK2WholROryIth8Kql9k496nSI+k6hI9FjgPocoad
 vDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796376306; x=1796981106;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eiiBPZb6w4wTZ/TqYJEhwGONMpCV2MRYU+wOMoHJQJ4=;
 b=xQhaAT5MedvGj16fqbuHLfDqODe899bINehTB5BSbbGp7q09vks0T1pyy9WjDn5BVw
 X7Da84W5bvXorHcKeqz/IvNluo54/B4BEayjDeJlYjR8VrF0Ov1Jfcc5xVuiUVJRmUo1
 qmoSftPy23SKDPgUpRnlRFipuTN2+jiqZK9d0SJyg5eelqR5Y0WGAiQRUWsBxrM3Eues
 ThMY89LOU0SASrmJ8rIcuTMPYkUrRl7HTPVLP6mk1zGaUBTtpK6kf1x5ACKsO35r/U+x
 M+ci4Hc9nJPJ3PsrDl/Y0bgNc0eL/EFFrpapvjXcl/V7zd91BosrBRUN+Bw7kis44WOp
 mZeA==
X-Gm-Message-State: AB4q+uGJQlSts/oC8Z+uPzKzPHXAQGRUQv1gZ75eNEhVt3XOzADF/Mr/
 DtfAr1phOfur5AqZ3kgdXNH8/5akPawL6SRvunAkndjLVn7K8sZ6oa43fJwwF/ySKfdp3xCoiVo
 WDliZewk0fea61QAvAgrynm+wtlwOQotIEEKdONXh2w==
X-Gm-Gg: AZFdTZcqcXZSUp2enka+j03+B4Morl/SAqEKUJv6+K7WOz7fyDX99j8fYzO1tcwMGz9
 7Q5xj4+NjylDmgA99q/9P4OIxCsIYzK3pPDmD0gGQWkDjsRI4YJZdLBfFjqdvUrh5RQlUrKEmKX
 2aBH3WCpIdRCQHYZq5TtNtP2FxC1AjlBceDBia3WysydXx76mRoVynf9dPP3NoIhX0eQ+cSjlb8
 9hWxju21mTunipzE7bUAldDq+UWocDbdleEJodBp2DIXen80g4Z+d2vb9D6quwRYL8bIbOI+zhy
 54Ck1b2japMfUSA2yzAS8Ujbsci99EgLQimQG3/UuLm5HBm+Js0IzyqBfb4tofPfT8UCHKvO44C
 iOYZJ+GbJnStAHwFcxaXovVHfSblIOgLA6Ok3Kf/y/eD9KgziwJuoSg5QmruwUljJarLx/3ZFgH
 CwcZXrO084nxsMNKpci54B
X-Received: by 2002:a05:690c:a6d0:20b0:8b3:17fc:1066 with SMTP id
 00721157ae682-8b660d90059mr5248287b3.44.1796376305779; Fri, 04 Dec 2026
 01:25:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
In-Reply-To: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 09:24:54 +0000
X-Gm-Features: Aa3M54rKrXyvgIHgbUuBJ4E9ahhD6wDqaUha6fCnSj5rk225dt8lupydf69KwaE
Message-ID: <CAFEAcA_qzvUEx8K0fP555DSyBgQbujaO8tBQTPNM9=AmPx3_3A@mail.gmail.com>
Subject: Re: [PATCH v6] hw/net: at least one TX queue and RX queue
To: Andrew Nguyen <xmphyr@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1132.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 04:46, Andrew Nguyen <xmphyr@gmail.com> wrote:
>
> Previously, there was no check for a minimum number of queues when
> validating a VMXNET3 configuration. Therefore, a migration state with
> zero RX queues and zero TX queues would be valid, meaning there are no
> interrupt indices to validate.
>
> This change will require at least one RX queue and one TX queue. Although
> there's no public specification for the minimum, zero queues just doesn't
> make sense. Guest software doesn't tend to program zero queues and other
> parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
> vmxnet3_indicate_packet():1052).
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
>
> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
>
> Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> This is a resolution for issue #4729:
> https://gitlab.com/qemu-project/qemu/-/work_items/4729. The issue is that
> a VMXNET3 configuration with 0 RX queues is loaded. When one of these RX
> queues is accessed anyway, say, rxq_descr[0], it could have an invalid
> interrupt index that was never validated in the first place.
>
> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>

For this version

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

