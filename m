Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126F7606A32D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EuqWKOsQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jPOD7N0f;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FOWJFEvo;
	dkim=neutral header.d=openvpn.com header.i=@openvpn.com header.a=rsa-sha256 header.s=google header.b=bpnjihu1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Reply-To:From:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:
	MIME-Version:Date:Message-ID:Sender:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=WWt+EGj7EBnz1+UE5HsJg5BLbIMFi0nnvmKGBkIwPgQ=; b=EuqWKOsQGnsM/YuPja77XL/Ggz
	Q9cL2NEwtmfkVTucPRZ+UqDkcXCIl67q6o35NPuLgHKqRTqkOjooz1nLRHCkhjQXzy70qXlqqU0IX
	L0iM8AOWkE+tG5EQi6o9svFWXBmuVldqeF7/aI7TJrA9EtS2HtM7tTkWx7Mz8LhrB+Ao=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbHmc-000000006uZ-2OrK;
	Wed, 09 Dec 2026 13:32:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <johan@openvpn.com>) id 1xbHmb-000000006uS-16qI
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 13:32:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Subject:From:MIME-Version:Date:Message-ID:
 Content-Type:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WK5di24ZT6D9uXV2qr+0bFNlSAhhGCyiRMBmqdwtBCo=; b=jPOD7N0fJPAKUA66QuDduRAoIW
 B/E3tNoeq5h96M494dHL3N+jAvkjWmL+R+za4S75LBqocmq5gTqIqArRnudxNi/CMIf0GlMIy8BDT
 0M5TzvzPaTS2VBctdjaoe+F8tP1Wt6rL/uxYn5asPkEO0PXL/J5J+UtpBnvgpGU9CUlA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Subject:From:MIME-Version:Date:Message-ID:Content-Type:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WK5di24ZT6D9uXV2qr+0bFNlSAhhGCyiRMBmqdwtBCo=; b=FOWJFEvoJhhERKv/ye1jXw1UX0
 0NhdlVLF8iIX5iyVAQCD8kN6C5+HgOOtN1rKGZb0eziPDPxPnHGZlIGgH+bC9zAS6CL7xEqPZLEJJ
 2E8LO1dnUraFvMXNLkr0+A0uiK5TwObdNLd9FUzKJtRlniv9q9wDHL4cOt7SYzXlO/yU=;
Received: from mail-dy1-f176.google.com ([74.125.82.176])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbHma-000000004B0-2jzd for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 13:32:33 +0000
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-3282db206d3so2051890eec.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 05:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.com; s=google; t=1796823147; x=1797427947; darn=lists.sourceforge.net;
 h=content-language:to:subject:from:user-agent:mime-version:date
 :message-id:content-type:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WK5di24ZT6D9uXV2qr+0bFNlSAhhGCyiRMBmqdwtBCo=;
 b=bpnjihu1bZzNmOc9xXxmYKiSwCTuYoT+oicV5RJ7//UTmRDlicUvHzlbvI3IOMb0a9
 V8zPy4JY7xc1wv2FvCL0ufoyzXQljA7ARAf2BJP45PZWoEJSbEiPsVjAyAp4qa0+by5a
 4FoHihKWamZys75h3m9Uupe3egs67zP+KofuU1AzAxDfPZ1DpZabcoAWJI6q6FMB9gRv
 JNXXsb17aCBLvtj4Jp4KgZEaw3K220fge1gNd04uu0gAfetvI3AdTxSpNcEDmb+hVbKt
 3rn4co+KRCPsa47uPfnUbhSUUbmq2Xjckl7IlNTFN75lsmbCNVELi7+gWqxmt10Xz8Pl
 YV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796823147; x=1797427947;
 h=content-language:to:subject:from:user-agent:mime-version:date
 :message-id:content-type:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WK5di24ZT6D9uXV2qr+0bFNlSAhhGCyiRMBmqdwtBCo=;
 b=VfV907vvH2YeSh8XkEVax7Psc0xVo7pmt/TWzQ901DqztUu2AXLhPAQkXdMUb7i5TO
 42Z6ry09Me/xRzJcQsxe0leYUpPxagmYHn2faTZP5XqMGsDD7F7GE2gqtrSW/6/cIpcF
 lX9lXmyTy3dRC0YX3uiHT/zSCoTzdQfjYkN97MEYO+XBhTutgmRBBg7qw/MfqeG82fCF
 qIxo7Vyb5HICMj5tW9iXSZDu/+BHaLeu4FAGqrqT27334M+75LkoSgBMD0unzRrhpaEf
 tMYlgYd8gZRGqkHD5eQ/4LtSMwOCUz08b0W+EX6lzPro8H4HBDzcdO3HDw0W0knloSt4
 9auw==
X-Gm-Message-State: AB4q+uHc7+U/BoB8wRPA1tG/sC8DfULLj5LAtdHyHUZoRBgeFnNvHFnx
 x6d+hJz/AsCYSLqbAKzddXDKJBXbhyolZaDpaoEdgPo9tv4zNaJGDOhHn1Gtl18NIZ8DcxMbh3J
 t5s6mHy8K7TFBPGwAP9izlZpadHoD/vZ5078881EwSinN4IuUaMn3qVYfiATbeXsRLZVTo4PXvA
 U2k6R2UjTBFA0=
X-Gm-Gg: AZFdTZclVJpwjQaIXhZLQ3tXu292ctfKg++7hZQfU52gFws2F5QqyeYwOO8I5hofFee
 dl+Gjdf00AFReAkzmrQ/qb1Xo0L/qxrcO3xIJbOdUFY7+vT75GMVOpy9e2HjXucMgekvk57iJm3
 kVNKVKq8STNfmqg0kX3ThIK09ZbOx9OmV1q90n+tLQ09U1jPthv83mk8jLC4B+nHMkYMsh2TPZZ
 I9ohqIw4vIArr6RMv5QNHUzz+OQURXqKrNMXim4PJLo3peFcan/4YU95B8ZhLKQv1fdlt3WDk9c
 +9MXEAXU0gQMugEqSUTkSEJuxtaJbE9ZHiPq5G787HXNouqFj4jD7rKAlM8wBcqzKJSQ7DEeer6
 JJDA5ouasu1jqY89o1x0eVB8YZBHBIhb6IKc47vh8X5sGK2u7xz8nIx6RfBQtWhPbRNTfHdL2Dm
 7cNQ/Hx+iUJSN9e5LZNUGkcs87UGc07JBRDdyTrh8998QZ30MJdmWUrgQTfGiHs067XkP+QCZjO
 t3znJX/lRYwUe6/h3WMD0ZAAfrR5SmAOyIaVOiG8lOvoL/SZPJR3XsHpKPN7S6ocfUR6H/6WUcY
 wrUYsr2Jf6MYkFV9WQmlW83FfKp+Hz82dT0HKZhqxDoldQZkouZj1deyDpBZ06UN/n59W4fuyfz
 VDzabKcY+vwjXq274Pg==
X-Received: by 2002:a05:6a20:9f44:b0:3fa:8368:638a with SMTP id
 adf61e73a8af0-41c5c0cf125mr3385599637.62.1796822771464; 
 Wed, 09 Dec 2026 05:26:11 -0800 (PST)
Received: from ?IPV6:2001:ee0:4fc2:28e0:5dcb:e6b9:a8cf:450f?
 ([2001:ee0:4fc2:28e0:5dcb:e6b9:a8cf:450f])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1746ea58bsm1551693a12.5.2026.12.09.05.26.08
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:26:11 -0800 (PST)
Message-ID: <d09bf9ae-f70a-45c2-b954-3b4ebc84f8ce@openvpn.com>
Date: Wed, 9 Dec 2026 20:26:04 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: openvpn-devel@lists.sourceforge.net
Content-Language: en-US
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbHma-000000004B0-2jzd
Subject: [Openvpn-devel]  IRC community meeting summary
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: Johan Draaisma via Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: Johan Draaisma <johan@openvpn.com>
Content-Type: multipart/mixed; boundary="===============0913172872071065442=="
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--===============0913172872071065442==
Content-Type: multipart/alternative;
 boundary="------------cr486HWIIvTjC0aBd6gk6Wdw"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------cr486HWIIvTjC0aBd6gk6Wdw
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Meeting summary for 9 December 2026:

  *

    *Updated: 2.7.10 release*
    2.7.10 was released. It contains among other things a DoS fix.
    It also addresses a regression with --route-method.
    January 13 2027 we intend to do a follow-up release as there are
    still more fixes and adjustments coming.

  *

    *New: correct path to report security issues*
    The only correct way is via security@openvpn.net email address for
    OpenVPN open source software.
    (and security@openvpn.com for commercial OpenVPN Inc. software
    offerings like Connect, CloudConnexa, Access Server).
    Other sites that we are not affiliated with that are offering to
    handle security reports for OpenVPN should not be used.
    We feel it important to remind people of this publicly as there have
    been shady sites offering to pay bug bounties for findings.

  *

    *New: community meetings*
    Meeting for 30 December is cancelled. Other dates still on.

As always you're welcome to join at #openvpn-meeting on Libera IRC 
network every Wednesday at 14:00 Central European Time.

Kind regards,
Johan Draaisma

--------------cr486HWIIvTjC0aBd6gk6Wdw
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p> Meeting summary for 9 December 2026:</p>
    <ul
style="box-sizing: inherit; list-style: circle; padding-left: 1rem; margin-top: 0px; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); color: rgba(0, 0, 0, 0.85); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Helvetica, Arial, sans-serif, &quot;Apple Color Emoji&quot;, &quot;Segoe UI Emoji&quot;, &quot;Segoe UI Symbol&quot;; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; text-align: start; text-indent: 0px; text-transform: none; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
      <li
style="box-sizing: inherit; margin-bottom: 0.2rem; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); margin-left: 1.5rem; list-style-type: disc;">
        <p
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);"><strong
style="box-sizing: inherit; font-weight: bolder; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">Updated:
            2.7.10 release</strong><br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          2.7.10 was released. It contains among other things a DoS fix.<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          It also addresses a regression with --route-method.<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          January 13 2027 we intend to do a follow-up release as there
          are still more fixes and adjustments coming.</p>
      </li>
      <li
style="box-sizing: inherit; margin-bottom: 0.2rem; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); margin-left: 1.5rem; list-style-type: disc;">
        <p
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);"><strong
style="box-sizing: inherit; font-weight: bolder; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">New:
            correct path to report security issues</strong><br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          The only correct way is via <a class="moz-txt-link-abbreviated" href="mailto:security@openvpn.net">security@openvpn.net</a> email address
          for OpenVPN open source software.<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          (and <a class="moz-txt-link-abbreviated" href="mailto:security@openvpn.com">security@openvpn.com</a> for commercial OpenVPN Inc. software
          offerings like Connect, CloudConnexa, Access Server).<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          Other sites that we are not affiliated with that are offering
          to handle security reports for OpenVPN should not be used.<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          We feel it important to remind people of this publicly as
          there have been shady sites offering to pay bug bounties for
          findings.</p>
      </li>
      <li
style="box-sizing: inherit; margin-bottom: 0.2rem; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); margin-left: 1.5rem; list-style-type: disc;">
        <p
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);"><strong
style="box-sizing: inherit; font-weight: bolder; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">New:
            community meetings</strong><br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          Meeting for 30 December is cancelled. Other dates still on.</p>
      </li>
    </ul>
    <p>As always you're welcome to join at #openvpn-meeting on Libera
      IRC network every Wednesday at 14:00 Central European Time. </p>
    <p>Kind regards,<br>
      Johan Draaisma<br>
    </p>
  </body>
</html>

--------------cr486HWIIvTjC0aBd6gk6Wdw--


--===============0913172872071065442==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0913172872071065442==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0913172872071065442==--

