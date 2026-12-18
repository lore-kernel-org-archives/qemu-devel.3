Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB0F606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpblbPrd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeMGC-0001y8-EE; Thu, 17 Dec 2026 19:55:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeMGA-0001wl-21
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 19:55:46 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeMG8-0003U5-Af
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 19:55:45 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38a456f1491so3839623eec.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 16:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797555342; x=1798160142; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rQA2Gw4X415BGN+fMJzoh+ik/R4rBXb3XQvj2uDsCUk=;
 b=fpblbPrdwhS92qpLm3gyjcWvGa6Twy+Rd0lIVV6VS9WB3Gv3MPremUbHvhp0//Ayc1
 UcJKPIV0qUSkwVLV5X3bdwg3xwA0YmdpYR8HpcV9i1269zC1cLGC7kXGtGs9gBGcN2Yo
 yDi0KSe2g/Mz7TFnauAz3cu1c1NSyPuuKEPGTwKooEoIbABEEw3rkDYtSEWJ95D+7jiN
 MKrP4enFU85ERCdj5F3q37j5a1NzlknC5zsZb7HV7ksT+seaM97dJKO548h1OngoAsOq
 wU2tfR8G97kkCr0m2rtnrEgNqkpmYvzytYqjAXQ6/yTGTDYsavw2C2pD+Q05orq1D0QQ
 0m8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797555342; x=1798160142;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rQA2Gw4X415BGN+fMJzoh+ik/R4rBXb3XQvj2uDsCUk=;
 b=rQAMdykVYrXavBYZ5+rldAH8orJU/5wWFbfSZEwGgSq2WnBT3LMGH4a0uBrzXh9ouf
 OS8hWO16p7iLsgeCfd+TIUNBMazo4Y6UqIB/B0GSkcTRBLzUk6fUf8DFLyk+hhwBdyiZ
 CbBz0AkzJSWCUzz2Owaub4g8Z+6ilWWylsjYkj9k/bpBzYnmB4803y+r5/a90xVzk3yU
 cEOPoGwCLLDLZjRkjI8kRhIJqOEFJRj/wGAohltFMR/FIOgBsJOgmCeU/rxB4VTYEJQt
 YM40TgvBCP8kTvllvpjsK1ckhvtMGbs6Sn+0U2rvZ2TuL9xSGWEd33tKI1/tDirxl4By
 /bbA==
X-Forwarded-Encrypted: i=1;
 AL+hErFmw3LnKY6+wjotPtjaP7fzkoXiJk9SyO3epK40v2HHrr/5PMFDRu7YN5CfKWj8n9FBtUO8eE1/4hFf@nongnu.org
X-Gm-Message-State: AB4q+uHMZMMeH4e290CR6/zVkzLx3aQ8LzS4x3LemHmTdw9reEcN/IA5
 iKPkpcmNSd9GAjsZuEyD3BoMWTjzrb/ae6WLaPtDHtqBc7JVFLQ0EDzu
X-Gm-Gg: AZFdTZcDiJ8enIrV9UgZqWRsEIfxV2YyExDb4WU7g/AgWJvpygSa5o4o/6M71QsyhYT
 oBNRizNgvCQf/r7RK/USPCtmSZ/HQUddCLcZp/ratTZ8drGNgkgQKxZlZAqcqqXlH0yJEhXG9n6
 SIQEWDaAMyyFmAKVZFW/LLi/6pUvOgK7xWJrxdTWhE/4WMaaoFVOWqA8BIcNTxG3wUafMsLZhNr
 tvyDuRDLmoekppK64VfstiEchURnyiQODo/yTb3nBYzoP6uh0g6fnrtw8XLrTmcqW0mn/mvA8Ym
 Vi2y8mmcwMs7rylbr4pseQM+FegTu7PqjqsX9tNdKT2utdkUeQOGOatEe/l7FaTiuy4pfmYHJa9
 tm0zpWWCV5TWkCDfBEYjGxRnkJHQhKIQ0LmN/nkr99PCxjGLEyzyOzi/V6M2dQ3q+WKVjKQ97An
 jscN93j76h+kwRX0PlPBGtT4cyJgDKsYa7yDqDEIf3d0IFHuOyYdpx2aMab/yb12HhA6cCuHxLy
 QNZ8dFhgQTVj+roLGjalAvyzUlOUv0T9tNVdRkmNQFUVLmamh0Bycwh77I4Bm3i1SMITEwg8xtt
 qZYgU3dzlgKa61mz5UwXRzzKF854mqmYP7T53J8ieDLy774ayBGL7BFqY6pXecR1RsSzUY2oMdW
 8EBHX
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id
 5a478bee46e88-38a72598f19mr5173141eec.10.1797555342420; 
 Thu, 17 Dec 2026 16:55:42 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm17919317eec.2.2026.12.17.16.55.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 16:55:42 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 09:58:46 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 07/13] hw/cxl: Avoid wrap around detection firing on
 size 0 LSA access
Message-ID: <aySFRq1Yy2Qoffs3@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-8-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-8-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:01:17PM -0800, Jonathan Cameron wrote:
> Oddly the specification doesn't rule out doing get or set of the Label
> Storage Area (LSA) with size 0 and nothing prevented that reaching the
> defensive assert that was there to ensure that insane LSA sizes didn't
> result in wrap around. Add a specific check for size 0 and let
> that through as valid.
> 
> Doesn't do anything useful, so OS not expected to issue such a command,
> but we still don't want to assert on it should the OS do so.
> 
> Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

lgtm
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/mem/cxl_type3.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> index 1ff01121f8..58c8bde13b 100644
> --- a/hw/mem/cxl_type3.c
> +++ b/hw/mem/cxl_type3.c
> @@ -1435,7 +1435,7 @@ static void validate_lsa_access(MemoryRegion *mr, uint64_t size,
>                                  uint64_t offset)
>  {
>      assert(offset + size <= memory_region_size(mr));
> -    assert(offset + size > offset);
> +    assert(size == 0 || offset + size > offset);
>  }
>  
>  static uint64_t get_lsa(CXLType3Dev *ct3d, void *buf, uint64_t size,
> -- 
> 2.43.0
> 

