Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8A2606A330
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dvz9bb46
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaaj3-0006Ub-BX; Mon, 07 Dec 2026 10:34:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaiy-0006Qd-Sg
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:33:57 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaiv-0000F9-2q
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:33:55 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4c685c751so27327917b3.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:33:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657632; cv=none;
 d=google.com; s=arc-20260327;
 b=cca8PWl55bSGu6Zi9ges/qCcBfJWgDRELhqoOlnW3JdnrPHAANC3SJsso2AcJtrE5O
 s0SKN+1vuq4/VqqY0PSA/m/3SSKS0jKFcPsrvaQsWEksbeWogg0br/xZI0uEPtdyMt40
 PSE0x4O/4i8m2w6T/UIZkJprpzDIe4qFrIVgML9eUyJMCHdLmEiWuWkAzcrZ8SsqyJOw
 N7BNSF5OqHpQyg/vIq9xL5flYVJkgTUVBOmarr50r65MA6QyQxUOrsDBZayCnUgRM+QZ
 rsO3+EPCNqNVEW6538kgFc+5sDAmzzb8dsjIBVQL/TdzFRC3+2zfAACftivsmg4M2W/4
 luSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=hxkUMuFZT9OIT2hrS/eOo0dY3L6xet1x5EmYeWQ/bX4=;
 fh=SUYvgngvsxBhT3KdAJawALOfrcGuG/WNjg51lqNRO6w=;
 b=PhdP3enRKMQbetM/hwJW1S9WO9IMJBnyNLoMO7VQqjZp/sJ1KhxPoillUFo4GYL56j
 Fspb7yHSptYXFr2Zog1r4CqQzpylTJff8nV+b15suHAKcDEC1jQet5COnSrlsJ8UTw92
 DoOhmz5PHIi3nYuKhT/sYEkT+a1/cH3rl/13HAvRdkFjaILUuG/I5/P3QUp3ZJys8uBR
 0SMosPVFUOB+HhLx0Cxnts4z3xwt2htFdTl+5lbn5PSpF5cWb30AlfXXwVCuNKbmRWsD
 YFgvbIZoQQ/YXTk4KMhSmfWT/iI8DWNoHQP2VXd3e1HDVdZCECa1+QNWEfIYwkdz51B7
 O4rQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657632; x=1797262432; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hxkUMuFZT9OIT2hrS/eOo0dY3L6xet1x5EmYeWQ/bX4=;
 b=dvz9bb46qHp7nE6cpaL7ATbQuvQ21tmdMJ8kCfNV7SMiiTB+np2+Jrkadz2l8vE/e2
 4uXtQkdK43vTxWGRKpHy7Uy7xUFhn7AHbeN6kW1dv/7A40t2vhq+deicvK0J9BzyGw/T
 eFEPwlekysI9p+qZrb4Cx2Iy4PXijvhEkMy8gIqEv00YLunmH5AhUSutFg7fevQf0IsE
 lMMX4AyDanrqJFo4nec3duc7YuYxqHAc3Nz6YtgQHT5dmrAIckhwuFkMK1rQZyFmcgi6
 uUbHyM3C3xiyUJm7k1mFkzMKczKNhHnsDNB4WrU0at0x27hoYhbeG9T95R7fnZrkCTSY
 pcqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657632; x=1797262432;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hxkUMuFZT9OIT2hrS/eOo0dY3L6xet1x5EmYeWQ/bX4=;
 b=pFfFU7LZwArnleL8v/9EPmO2ThjbfflxAuaCMHX8v36iB9qam9hI/QCRTCHBkYH22w
 Ioh6BAHJAcabqwpiUFn1X0sUf4XQ2lidcRhR6+INlFui+dPh3K4ySEH1aanUvmy3FZOm
 vpSYBoFbfA0V18jY2OAplPNOaEZx63NAaZ7LPCBFQIwKD6AT3HpojKtJA9zPGywoFilx
 7y918XlXAqruEDZl+EREEyANzd99YULRm7Rfvs4evlNxbbBvRv/CpqcP09HfNijrtQD5
 910E92gGtihBLppOVYOXp/r+aHVnZzKq9DFzZKhouVeMnD4dcZ/+4qTXBlsgNuYNpJmi
 e/CQ==
X-Gm-Message-State: AB4q+uF15cqeoksXUhMXTxSIz+Cy2cNCQt8ejkOXRLWSgkGMopTWvYyB
 64E5ScbkfFzqPl6kXSkTroJ5dom65dshKwAAIlJVxYVIXUfa46/b4lH4mLwQneEEoIV0MmwNYQa
 PYHgKvTELx0kqbstbSy81iqSfB3EFzv/P7UF3VhrVNQ==
X-Gm-Gg: AZFdTZfPlPp7K/Qop8qwLgbHk/CAIfXA5TpEPLo0UMJK+33fMB7FxDgoFrBvBxajc+i
 WnFufo8iscxAKEbbfHeO7FNt0d0art2kKT6iXF/Q/OBm7TpO+EjPU9JxZ0Q3ujPwHFOBepYzFCs
 1Me70YOn6ybAsAA19WsdR9fA39hMD/IV/uivOU3jHuHs1vSrGSSVfNgwoYtqRpI0ca4v1Wzedga
 zdj5c2VPiTNCq5zyNvI+e6Oc8Iz3Kbc5sjXgtR9RWu3ih52Q3jGerpVwdXql5Aimb+7d5E/DOQz
 xmExoMvQhP90yu+a34gNZo5GdAzitxJBOWma4F9F+vMwAfU+wXPhKMCI3jPQbtyM9TepgrCijnG
 gCgZOEEpFeeDsW70sRiCXOmIiBDNg86T9s0B2kUylZvf4LU7RuwchiSr/HpjBp29UvzKyc/5vMQ
 A8ObFTjAH7hOKrpb+e0BQw
X-Received: by 2002:a05:690c:4cb3:b0:8b3:615b:71d5 with SMTP id
 00721157ae682-8b660de6234mr37764257b3.107.1796657631501; Mon, 07 Dec 2026
 07:33:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109161443.724122-1-peter.maydell@linaro.org>
 <83f64026-b00c-4764-abf3-17fb7d259c9a@redhat.com>
In-Reply-To: <83f64026-b00c-4764-abf3-17fb7d259c9a@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:33:40 +0000
X-Gm-Features: Aa3M54qPnfa2h4Z2N3YrmJZO0BLQiua-zCSKM4tlIeZHROG9nGrIabv-CfW95ws
Message-ID: <CAFEAcA8DfmQVUFc7mv=TZ3zHjxNR_d3fgdr2+6iXa2tpXM17mg@mail.gmail.com>
Subject: Re: [PATCH] tests/functional: Allow Asset() to work with non-HTTP URLs
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 9 Nov 2026 at 16:39, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 09.11.26 um 17:14 schrieb Peter Maydell:
> > The Asset() implementation only works with HTTP URLs because it
> > assumes that the object it gets back from urllib.request.urlopen()
> > has a getheader() method.  This is only true for the HTTPResponse
> > object that HTTP URLs produce, not for the urllib.request.addinfourl
> > object that file, data and FTP URLs produce.
> >
> > File URLs are obviously not useful for public QEMU tests, but they
> > can be helpful for iterating locally on the asset to be used by a
> > test before putting the final asset image up somewhere public.
> >
> > Get the Content-Length header with resp.headers.get(), which works on
> > both object types, and matches how the urllib documentation suggests
> > getting headers.
> >
> > Fixes: 7524e1b33679dc13 ("tests/functional/asset: Verify downloaded size")
> > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> > ---
> >   tests/functional/qemu_test/asset.py | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/tests/functional/qemu_test/asset.py b/tests/functional/qemu_test/asset.py
> > index 0abd89e0a38..780b995b703 100644
> > --- a/tests/functional/qemu_test/asset.py
> > +++ b/tests/functional/qemu_test/asset.py
> > @@ -139,7 +139,7 @@ def _try_to_fetch(self, tmp_cache_file):
> >                   with tmp_cache_file.open("xb") as dst:
> >                       with urllib.request.urlopen(self.url) as resp:
> >                           copyfileobj(resp, dst)
> > -                        length_hdr = resp.getheader("Content-Length")
> > +                        length_hdr = resp.headers.get("Content-Length")
> >
> >                   # Verify downloaded file size against length metadata, if
> >                   # available.
>
> Reviewed-by: Thomas Huth <thuth@redhat.com>

Thanks for the review. This didn't make it into 11.2, but I've queued
it to target-arm.next for 12.0.

-- PMM

